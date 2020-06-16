From: "bouk" <bouk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go: add CoreFoundation and Security frameworks for cgo on darwin
Date: Tue, 16 Jun 2020 09:39:11 +0000
Message-ID: <90592.rc440720863@nixpkgs.nixlore.dev>
In-Reply-To: <90592.patch.a9af5ce5a8ff@nixpkgs.nixlore.dev>
References: <90592@nixpkgs.nixlore.dev> <90592.patch.a9af5ce5a8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90592#discussion_r440720863
X-GitHub-Login: bouk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go/1.14.nix b/pkgs/development/compilers/go/1.14.nix
> @@ -229,6 +232,17 @@ stdenv.mkDerivation rec {
>      runHook postInstall
>    '';
>  
> +  # These flags are needed to ensure the standard library compiles correctly
> +  postInstall = optionalString stdenv.isDarwin (with darwin.apple_sdk.frameworks; ''
> +    wrapProgram $out/share/go/bin/go \
> +      --suffix CGO_CFLAGS  ' ' '-iframework ${CoreFoundation}/Library/Frameworks -iframework ${Security}/Library/Frameworks' \
> +      --suffix CGO_LDFLAGS ' ' '-F${CoreFoundation}/Library/Frameworks -F${Security}/Library/Frameworks'

I could also use NIX_CFLAGS and NIX_LDFLAGS, not sure what's best?
