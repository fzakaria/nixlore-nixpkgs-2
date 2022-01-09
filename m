From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/wordpress: Drop old deprecated interface
Date: Sun, 09 Jan 2022 12:55:00 +0000
Message-ID: <152674.rc780778167@nixpkgs.nixlore.dev>
In-Reply-To: <152674.rc780426384@nixpkgs.nixlore.dev>
References: <152674@nixpkgs.nixlore.dev> <152674.rc780426384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152674#discussion_r780778167
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
> @@ -15,15 +15,12 @@ import ./make-test-python.nix ({ pkgs, ... }:
> [...]
>        services.httpd.logPerVirtualHost = true;
>  
> -      services.wordpress = {
> -        # Test support for old interface
> +      services.wordpress.sites = {
>          "site1.local" = {
> -          database.tablePrefix = "site1_";
> +          database.tablePrefix = "site2_";

Good catch @mohe2015, fixed it!
