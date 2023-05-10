From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustfmt: fix on darwin
Date: Wed, 10 May 2023 15:02:13 +0000
Message-ID: <231078.rc1190045442@nixpkgs.nixlore.dev>
In-Reply-To: <231078.rc1189959754@nixpkgs.nixlore.dev>
References: <231078@nixpkgs.nixlore.dev> <231078.rc1189959754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231078#discussion_r1190045442
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustfmt.nix b/pkgs/development/compilers/rust/rustfmt.nix
> @@ -15,6 +15,11 @@ rustPlatform.buildRustPackage rec {
>      rustPlatform.rust.rustc.llvm
>    ] ++ lib.optional stdenv.isDarwin Security;
>  
> +  preFixup = lib.optionalString stdenv.isDarwin ''

I agree that it should be commented. I was unsure on what was the best way to do so. I've copied the comment verbatim.
