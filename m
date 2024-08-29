From: "johnbchron" <johnbchron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tikv: init at 6.3.0
Date: Thu, 29 Aug 2024 20:32:29 +0000
Message-ID: <195328.c2318921125@nixpkgs.nixlore.dev>
In-Reply-To: <195328@nixpkgs.nixlore.dev>
References: <195328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195328#issuecomment-2318921125
X-GitHub-Login: johnbchron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference, this is my expression for `8.1.1`:

```nix
{ pkgs }: let
  version = "8.1.1";

  arch = {
    x86_64-linux = "amd64";
    aarch64-linux = "arm64";
  }.${pkgs.system};
  
  url = "https://download.pingcap.org/tidb-community-server-v${version}-linux-${arch}.tar.gz";

  full-archive = pkgs.fetchzip {
    url = url;
    hash = "sha256-ZtFqm4PllBRIGiRLzBynWvdcmegXD8WMPzknXwJYKBg=";
  };

  make-binary = name: let
    pname = "${name}-server";
  in pkgs.stdenv.mkDerivation {
    inherit pname version;
    
    src = "${full-archive}/${name}-v${version}-linux-${arch}.tar.gz";

    nativeBuildInputs = [ pkgs.autoPatchelfHook ];
    buildInputs = [ pkgs.glibc pkgs.libgcc ];

    dontUnpack = true;
    buildPhase = ''
      tar -xzf $src
      autoPatchelf $pname/bin/
    '';
   
    installPhase = ''
      mkdir -p $out/bin
      cp ${pname} $out/bin/${pname}
    '';
  };

  make-docker-image = name: let
    binary = make-binary name;
  in pkgs.dockerTools.buildLayeredImage {
    name = "${name}-server";
    tag = version;

    contents = [ pkgs.tzdata ];

    config = {
      Cmd = [ "${binary}/bin/${name}-server" ];
      Entrypoint = [ "${pkgs.tini}/bin/tini" ];
      Env = [
        "RUST_BACKTRACE=1"
        "TZ=Etc/UTC"
      ];
    };

    extraCommands = ''
      mkdir tmp/
    '';
  };

in {
  tikv-server = make-binary "tikv";
  tikv-image = make-docker-image "tikv";
  pd-server = make-binary "pd";
  pd-image = make-docker-image "pd";
}
```

I spent several days trying to build from source, and I failed. It's super difficult because it needs a ton of libs present, plus it relies on build scripts in git dependencies that rely on relative paths across git submodules, which nothing populates correctly. Even so, when I got past that by manually patching in *the entire RocksDB source*, there are clang version conflicts that I have no ability to solve. A living hell.

Packaging the binary is much easier, partly since the "offline" version is as close to statically linked as one could expect, without it being actually statically linked. It does use `chrono 4.20` which needs `tzdata` and `TZ` or a populated `/etc/localtime`, as illustrated in the docker image.

Also the functions defined in the above expression could be used to package any of the components in the TiDB ecosystem, as described on [this page](https://docs.pingcap.com/tidb/stable/binary-package).

I'm not sure what the `nixpkgs` rules are for using binary versions of open source packages, but I feel that using the offline installation artifacts here is a decent maintainability compromise, given the complexity involved in building from source.

Feel free to use this or not use it; I'm just dropping this off to be helpful, since my use-case is covered. Cheers!
