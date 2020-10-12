From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-edit: fix Darwin build
Date: Mon, 12 Oct 2020 18:47:08 +0000
Message-ID: <100289.rc503473310@nixpkgs.nixlore.dev>
In-Reply-To: <100289.patch.f91426713b85@nixpkgs.nixlore.dev>
References: <100289@nixpkgs.nixlore.dev> <100289.patch.f91426713b85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100289#discussion_r503473310
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-edit/default.nix b/pkgs/tools/package-management/cargo-edit/default.nix
> @@ -15,15 +14,25 @@ rustPlatform.buildRustPackage rec {
>  
>    cargoSha256 = "1h1sy54p7zxijydnhzvkxli90d72biv1inni17licb0vb9dihmnf";
>  
> -  nativeBuildInputs = [ pkg-config ];
> -  buildInputs = [ openssl ] ++ lib.optionals stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];
> +  nativeBuildInputs = [
> +    pkg-config
> +    xcbuild # the cc crate attempts to run xcbuild

This should not be necessary once staging is merged in master:

https://github.com/NixOS/nixpkgs/pull/97000

Maybe add a reference + comment that this should be removed once that PR lands?

Also, the `xcbuild` dependency should (probably) be conditional so that's only used on Darwin.
