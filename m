From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.rewrite-tbd: only build on darwin
Date: Mon, 08 Nov 2021 04:14:12 +0000
Message-ID: <144990.rc744395331@nixpkgs.nixlore.dev>
In-Reply-To: <144990.rc744288391@nixpkgs.nixlore.dev>
References: <144990@nixpkgs.nixlore.dev> <144990.rc744288391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144990#discussion_r744395331
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/rewrite-tbd/default.nix b/pkgs/os-specific/darwin/rewrite-tbd/default.nix
> @@ -13,4 +13,8 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = [ cmake pkg-config ];
>    buildInputs = [ libyaml ];
> +
> +  meta = with lib; {
> +    platform = platforms.darwin;

Could you also add `meta.description`? It's not clear what this package does (even when looking at the homepage).
