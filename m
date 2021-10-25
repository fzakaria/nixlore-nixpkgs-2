From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meilisearch: 0.21.1 -> 0.23.1
Date: Mon, 25 Oct 2021 03:06:25 +0000
Message-ID: <142297.rc735228581@nixpkgs.nixlore.dev>
In-Reply-To: <142297.rc735134959@nixpkgs.nixlore.dev>
References: <142297@nixpkgs.nixlore.dev> <142297.rc735134959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142297#discussion_r735228581
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/meilisearch/default.nix b/pkgs/servers/search/meilisearch/default.nix
> @@ -1,51 +1,30 @@
> [...]
>  
> -let
> -  version = "0.21.1";
> +let version = "0.23.1";
> +in
> +rustPlatform.buildRustPackage {
> +  pname = "meilisearch";
> +  inherit version;

I didn't want to use rec. I would like to avoid it for a bit, just to see how it feels.
I don't really like the fact that you have to think to know what attributes are being re-used.
I'm experimenting for a while on not using rec at all. I should have a more formed opinion in 6 months.
Thank you for taking the time to review though!
