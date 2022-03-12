From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sipp: 3.6.0 -> 3.6.1
Date: Sat, 12 Mar 2022 11:33:23 +0000
Message-ID: <163612.rc825288118@nixpkgs.nixlore.dev>
In-Reply-To: <163612.rc825287182@nixpkgs.nixlore.dev>
References: <163612@nixpkgs.nixlore.dev> <163612.rc825287182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163612#discussion_r825288118
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sipp/default.nix b/pkgs/development/tools/misc/sipp/default.nix
> @@ -1,29 +1,30 @@
> [...]
> -    cp pcap/* $out/share/pcap
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    mv sipp $out/bin
>    '';
>  
> -  buildInputs = [ncurses libpcap];
> +  buildInputs = [ ncurses libpcap cmake openssl git ];

Hmm, okay, maybe it's because of nix-update.
But when I omit cmake the build fails:
```
nix-update --shell sipp
$ nix eval --json --impure --experimental-features nix-command --expr (
    let
      inputs = (if (builtins.hasAttr "overlays" (builtins.functionArgs (import ./.))) then { overlays = []; } else { });
    in
    with import ./. inputs;
    let
      pkg = sipp;
      raw_version_position = builtins.unsafeGetAttrPos "version" pkg;

      position = if pkg ? isRubyGem then
        raw_version_position
      else
        builtins.unsafeGetAttrPos "src" pkg;
    in {
      name = pkg.name;
      old_version = (builtins.parseDrvName pkg.name).version;
      inherit raw_version_position;
      filename = position.file;
      line = position.line;
      urls = pkg.src.urls or null;
      url = pkg.src.url or null;
      rev = pkg.src.url.rev or null;
      hash = pkg.src.outputHash or null;
      mod_sha256 = pkg.modSha256 or null;
      vendor_sha256 = pkg.vendorSha256 or null;
      cargo_sha256 = pkg.cargoHash or pkg.cargoSha256 or null;
      tests = builtins.attrNames (pkg.passthru.tests or {});
    })
fetch https://github.com/SIPp/sipp/releases.atom
Not updating version, already 3.6.1
$ nix-shell /var/folders/vz/xyrkgnq92mx38v189hk6swbm0000gq/T/tmpy4ya3ypz/default.nix
this derivation will be built:
  /nix/store/90i5gbca96nnxd6s4c58vk1hra6ff0xn-sipp-3.6.1.drv
building '/nix/store/90i5gbca96nnxd6s4c58vk1hra6ff0xn-sipp-3.6.1.drv'...
unpacking sources
unpacking source archive /nix/store/izq8s473yngcspikgafzcx2ppk8jp5bw-sipp-3.6.1.tar.gz
source root is sipp-3.6.1
setting SOURCE_DATE_EPOCH to timestamp 1600287963 of file sipp-3.6.1/sipp.1
patching sources
configuring
/nix/store/1ym02gx4cmvrxfr1drxfg1dqs9djla86-stdenv-darwin/setup: line 1362: cmake: command not found
error: builder for '/nix/store/90i5gbca96nnxd6s4c58vk1hra6ff0xn-sipp-3.6.1.drv' failed with exit code 127;
       last 7 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/izq8s473yngcspikgafzcx2ppk8jp5bw-sipp-3.6.1.tar.gz
       > source root is sipp-3.6.1
       > setting SOURCE_DATE_EPOCH to timestamp 1600287963 of file sipp-3.6.1/sipp.1
       > patching sources
       > configuring
       > /nix/store/1ym02gx4cmvrxfr1drxfg1dqs9djla86-stdenv-darwin/setup: line 1362: cmake: command not found

```

Regarding git, cmake gives me an info that it can't find git

```
-- Looking for le16toh - not found
-- Could NOT find Git (missing: GIT_EXECUTABLE)
-- Configuring done
```
However, omiting git doesn't seem to affect the build.
