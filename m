From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwimap: fix build on darwin
Date: Mon, 03 Oct 2022 06:20:15 +0000
Message-ID: <194109.rc985409855@nixpkgs.nixlore.dev>
In-Reply-To: <194109.rc985290158@nixpkgs.nixlore.dev>
References: <194109@nixpkgs.nixlore.dev> <194109.rc985290158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194109#discussion_r985409855
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/uwimap/default.nix b/pkgs/tools/networking/uwimap/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>    hardeningDisable = [ "format" ];
>  
>    buildInputs = [ openssl ]
> +    ++ lib.optional stdenv.isDarwin libkrb5
>      ++ lib.optional (!stdenv.isDarwin) pam;

I'm actually going to change this to match the make target condition. Especially if we want to broaden this to `platforms.unix`, because I believe PAM is not Linux exclusive.
