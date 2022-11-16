From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling to x86_64-darwin from aarch64-darwin seems broken
Date: Wed, 16 Nov 2022 22:56:31 +0000
Message-ID: <180771.c1317785816@nixpkgs.nixlore.dev>
In-Reply-To: <180771@nixpkgs.nixlore.dev>
References: <180771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180771#issuecomment-1317785816
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Im not entirely clued into the distinction here, so Ill give a quick tldr of what Im trying to do. Im trying to cross-compile https://github.com/salesforce/p4-fusion for x86_64 from aarch64, as one of the dependencies (helix-core-api) only provides `.h` and `.a` files for x86_64 targets, and then run the resulting x86_64 binary transparently via rosetta. It has some other system dependencies (zlib, libiconv etc) that also need to be provided as inputs.

Thanks for the explanation. The difference is `pkgsCross` uses an aarch64-darwin to x86_64-darwin cross-compiler while `pkgsx86_64Darwin` uses x86_64-darwin packages running under Rosetta 2.

> Current unrefined (and definitely not functional yet) flake:
>
> flake.nix

There are a couple of ways you can achieve what you are trying to do without using `pkgsCross`. One would be to use `pkgs.pkgsx86_Darwin` where you use `pkgs` currently (e.g., `pkgs.pkgsx86_64Darwin.clangStdenv.mkDerivation`, etc). The other is to write your derivation for x86_64-darwin and pass `--system x86_64-darwin` to `nix build`.

You can also assign the x86_64-darwin package to the aarch64-darwin, which is what I did in the modified flake below. Note that I had to make a few changes to get it to build.

* I switched it to `nixpkgs-unstable` because `p4` was failing to build on Darwin;
* I had to use `install_name_tool` to fix up the vendored `libgit2`;
* The `cmakeConfigurePhase` doesn’t pick up `libssh2`, though I didn’t really dig into why; and
* It won’t link against OpenSSL 1.1 or 3.0, but I got it to link against LibreSSL by stubbing out `SSL_COMP_free_compression_methods`.

The LibreSSL thing is a terrible hack, but I wanted to avoid linking against OpenSSL 1.0.2 if I could because it’s marked as insecure in nixpkgs and unsupported upstream.

flake.nix
```
{
  description = "sample text";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }: {

    packages.aarch64-darwin.default = self.packages.x86_64-darwin.default;

    packages.x86_64-darwin.default = 
      let 
        pkgs = import nixpkgs { system = "x86_64-darwin"; };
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
            hash = "sha256-rUXuBoXuOUanWxutd7dNgjn2vLFvHQ0IgCIn9vG5dgs=";
          })
          (pkgs.fetchzip {
            name = "helix-core-api";
            url = "https://cdist2.perforce.com/perforce/r21.1/bin.macosx1015x86_64/p4api.tgz";
            hash = "sha256-KctrQcglwEHav+9m7ipw0fX4dds079/TVFlKONYlQeQ=";
          })
        ];

        sourceRoot = name;

	postUnpack = ''
	  echo 'extern "C" void SSL_COMP_free_compression_methods(void) { }' > $sourceRoot/p4-fusion/libressl.cc
	'';

        preBuild = ''
          mkdir -p $NIX_BUILD_TOP/$sourceRoot/vendor/helix-core-api/mac
          cp -R $NIX_BUILD_TOP/helix-core-api/* $NIX_BUILD_TOP/$sourceRoot/vendor/helix-core-api/mac
        '';

        buildInputs = with pkgs; with darwin.apple_sdk.frameworks; [
          cmake
          pkg-config
	  libressl
          libiconv
          pcre
          (libssh2.override { openssl = libressl; })
          zlib
          gss
          openssh_gssapi
          p4
          CFNetwork
          Cocoa
        ];

        postInstall = ''
          mkdir -p "$out/bin"
          cp p4-fusion/p4-fusion "$out/bin/p4-fusion"
	  install_name_tool "$out/bin/p4-fusion" \
	    -change '@rpath/libgit2.1.4.dylib' "$out/lib/libgit2.1.4.dylib"
        '';
      };
  };
}
```
