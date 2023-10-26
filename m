From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coder: fix build and update to v2.0.2
Date: Thu, 26 Oct 2023 15:18:50 +0000
Message-ID: <253235.c1781338053@nixpkgs.nixlore.dev>
In-Reply-To: <253235@nixpkgs.nixlore.dev>
References: <253235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253235#issuecomment-1781338053
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Regardless of that issue, even if you get it running environments won't actually come up because the webserver doesn't have the binaries to serve up to the containers :/
>
> Does that affect use as a Coder client, as a Coder server or both? (The same package is used for both use-cases as far as I can tell.)

Just as a server (which is what I cared about most).

I solved my immediate issues by using downloading the binaries from Coder directly:
```nix
{ lib
, fetchurl
, installShellFiles
, makeWrapper
, terraform
, stdenvNoCC
, unzip
}:
let
  inherit (stdenvNoCC.hostPlatform) system;
in

stdenvNoCC.mkDerivation rec {
  pname = "coder";
  version = "2.1.5";

  src = fetchurl {
    sha256 = {
      x86_64-linux = "sha256-yIhyVxsYfMfsNvMu6wohs/57FXYCnPSibR8l3eu1p3M=";
      x86_64-darwin = lib.fakeHash;
      aarch64-linux = lib.fakeHash;
      aarch64-darwin = "sha256-yDIns1iZ2wEpXBQLoo/krchv+ETL3rpmFbDvAu1VkXA=";
    }.${system};

    url =
      let
        systemName = {
          x86_64-linux = "linux_amd64";
          aarch64-linux = "linux_arm64";
          x86_64-darwin = "darwin_amd64";
          aarch64-darwin = "darwin_arm64";
        }.${system};

        ext = {
          x86_64-linux = "tar.gz";
          aarch64-linux = "tar.gz";
          x86_64-darwin = "zip";
          aarch64-darwin = "zip";
        }.${system};
      in
      "https://github.com/coder/coder/releases/download/v${version}/coder_${version}_${systemName}.${ext}";
  };

  nativeBuildInputs = [
    installShellFiles
    makeWrapper
    unzip
  ];

  unpackPhase = ''
    printf 'Decompressing %s\n' "$src"
    case $src in
        *.tar.gz) tar -xz -f "$src" ;;
        *.zip)    unzip      "$src" ;;
    esac
  '';

  installPhase = ''
    mkdir -p $out/bin
    cp coder $out/bin
  '';

  postInstall = ''
    installShellCompletion --cmd coder \
      --bash <($out/bin/coder completion bash) \
      --fish <($out/bin/coder completion fish) \
      --zsh <($out/bin/coder completion zsh)

    wrapProgram $out/bin/coder --prefix PATH : ${lib.makeBinPath [ terraform ]}
  '';

  # integration tests require network access
  doCheck = false;

  meta = {
    description = "Provision software development environments via Terraform on Linux, macOS, Windows, X86, ARM, and of course, Kubernetes";
    homepage = "https://coder.com";
    license = lib.licenses.agpl3;
    maintainers = [ lib.maintainers.ghuntley lib.maintainers.urandom ];
    broken = false;
  };
}
```
But as a client this PR + updating the version should work totally fine.
