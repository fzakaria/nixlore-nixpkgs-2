From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pngloss: init at unstable-2020-11-25
Date: Mon, 27 Jun 2022 15:26:09 +0000
Message-ID: <179345.rc907513972@nixpkgs.nixlore.dev>
In-Reply-To: <179345.patch.47d35130e118@nixpkgs.nixlore.dev>
References: <179345@nixpkgs.nixlore.dev> <179345.patch.47d35130e118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179345#discussion_r907513972
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pngloss/default.nix b/pkgs/tools/graphics/pngloss/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  
> +  meta = with lib;{
> +    description = "Lossy compression of PNG images";
> +    homepage = "https://github.com/foobaz/pngloss";
> +    license = licenses.mit;
> +    platforms = platforms.all;
> +  };
> +}

```suggestion
{ lib, stdenv, fetchFromGitHub, pkg-config, libpng, zlib }:

stdenv.mkDerivation rec {
  pname = "pngloss";
  version = "unstable-25-11-2020";

  src = fetchFromGitHub {
    owner = "foobaz";
    repo = pname;
    rev = "559f09437e1c797a1eaf08dfdcddd9b082f0e09c";
    sha256 = "sha256-dqrrzbLu4znyWOlTDIf56O3efxszetiP+CdFiy2PBd4=";
  };

  nativeBuildInputs = [ pkg-config ];
  buildInputs = [
    libpng
    zlib
  ];
	
  installPhase = ''
    runHook preInstall

    install -D ./src/pngloss $out/bin/pngloss

    runHook postInstall
  '';

  meta = with lib; {
    description = "Lossy compression of PNG images";
    homepage = "https://github.com/foobaz/pngloss";
    license = licenses.mit;
    platforms = platforms.all;
  };
}
```
Welcome to nixpkgs! As this is normal for anyone's first PR there's quite a few things here. I've taken the liberty to make some adjustments in this review and I'll try to explain my reasoning as best as I can here.


The first thing is that you should not use pkgs in the passed attributes on the first line. It is preferred to pass all dependencies one by one.


Then, `name`, in nixpkgs, is not an attribute that you should set. It's canonical definition is `pname-version`. So you should always set those. In this case version is a date because you aren't referencing an exact version.


When you are fetching code from github, it is preferred to use `fetchFromGitHub` instead of `fetchzip`. It has an easier and more native interface.


Putting all dependencies into buildInputs might look like it works. But there's a differentiation to make between libraries that are linked and tools that are used in build time.
The programs/tools go into nativeBuildInputs, because when you cross compile they still have to be native to your own architecture, not the one you're compiling to.


Then a bigger mistake, instead of supplying your own build script `mkDerivation` can do all of it for you already.
In your build script you still seem to copy the binary over manually, so I included that in the idiomatic way by using the `installPhase`.


An entry in pkgs/top-level/all-packages.nix is missing. See here on how to add one: https://github.com/NixOS/nixpkgs/pull/178888/files#diff-ab5748dc9567516fefba8344056b51ec1866adeace380f46e58a7af3d619ea22. You just need to change the name, the path and the location in the file (roughly alphabetically) 


Now at last, in the `meta` attribute you need to add yourself as a maintainer. You can do that as described here: https://nixos.org/manual/nixpkgs/stable/#var-meta-maintainers. You should add your entry somewhat alphabetically sorted though.



If you have any questions, please ask them. We all start somewhere :sweat_smile:
