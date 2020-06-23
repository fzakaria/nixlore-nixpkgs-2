From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: fix werkzeug.contrib import
Date: Tue, 23 Jun 2020 13:26:33 +0000
Message-ID: <91356.rc444221817@nixpkgs.nixlore.dev>
In-Reply-To: <91356.patch.dec248b07f8a@nixpkgs.nixlore.dev>
References: <91356@nixpkgs.nixlore.dev> <91356.patch.dec248b07f8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91356#discussion_r444221817
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/searx/default.nix b/pkgs/servers/web-apps/searx/default.nix
> @@ -14,6 +14,11 @@ buildPythonApplication rec {
>      sha256 = "0hfa4nmis98yvghxw866rzjpmhb2ln8l6l8g9yx4m79b2lk76xcs";
>    };
>  
> +  patches = [(fetchpatch {
> +    url = "https://github.com/asciimoo/searx/commit/b8b13372c8fd3bfe978a1c724ab98b05348df054.patch";
> +    sha256 = "0wrcywxihxiz1dka3mjbzprv8qznan0x4b0qjn0zfd8167pdwnk2";

Please note that fetchpatch is not compatible with hashes returned by `nix-prefetch-url`.
