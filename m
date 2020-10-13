From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-edit: fix Darwin build
Date: Tue, 13 Oct 2020 09:39:35 +0000
Message-ID: <100289.rc503811527@nixpkgs.nixlore.dev>
In-Reply-To: <100289.rc503473310@nixpkgs.nixlore.dev>
References: <100289@nixpkgs.nixlore.dev> <100289.rc503473310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100289#discussion_r503811527
X-GitHub-Login: happysalada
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

Thanks!
I didn't know that was the prefered manner. Will keep it in mind for next time.
