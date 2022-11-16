From: "Strum355" <Strum355@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Wed, 16 Nov 2022 15:10:09 +0000
Message-ID: <180771.c1317172775@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1317172775
X-GitHub-Login: Strum355
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you need actually cross-built tools or just access to the x86_64-darwin versions? If the latter, you can use `pkgsx86_64Darwin` to access x86_64-darwin packages from aarch64-darwin (e.g., `pkgsx86_64Darwin.cargo`).

Im not entirely clued into the distinction here, so Ill give a quick tldr of what Im trying to do.
Im trying to cross-compile https://github.com/salesforce/p4-fusion for x86_64 from aarch64, as one of the dependencies (helix-core-api) only provides `.h` and `.a` files for x86_64 targets, and then run the resulting x86_64 binary transparently via rosetta. It has some other system dependencies (zlib, libiconv etc) that also need to be provided as inputs.

Current unrefined (and definitely not functional yet) flake:

flake.nix
```nix
{
  description = "sample text";

  outputs = { self, nixpkgs }: {

    packages.aarch64-darwin.default = 
      let 
        pkgs = nixpkgs.legacyPackages.aarch64-darwin.pkgsCross.x86_64-darwin;
      in
        pkgs.clangStdenv.mkDerivation rec {
        name = "p4-fusion";
        version = "v1.12";

        srcs = [
          (pkgs.fetchFromGitHub {
            inherit name;
            owner = "salesforce";
            repo = "p4-fusion";
            rev = "3ee482466464c18e6a635ff4f09cd75a2e1bfe0f";
            sha256 = "sha256-rUXuBoXuOUanWxutd7dNgjn2vLFvHQ0IgCIn9vG5dgs=";
          })
          (pkgs.fetchzip {
            name = "helix-core-api";
            url = "https://cdist2.perforce.com/perforce/r21.1/bin.macosx1015x86_64/p4api.tgz";
          })
        ];

        sourceRoot = name;

        preBuild = ''
          mkdir -p ./vendor/helix-core-api/mac
          cp -R ../helix-core-api ./vendor/helix-core-api/mac
        '';

        nativeBuildInputs = with pkgs; [
          openssl
          cmake
          libiconv
          pkg-config
          pcre
          libssh2
          zlib
          gss
          openssh_gssapi
          p4
        ];

        buildInputs = with pkgs; [
          openssl
          libiconv
          pcre
          libssh2
          zlib
          gss
          openssh_gssapi
          p4
        ];
      };
  };
}
```
