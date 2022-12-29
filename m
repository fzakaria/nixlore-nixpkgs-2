From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: remove download of data files
Date: Thu, 29 Dec 2022 18:52:00 +0000
Message-ID: <208180.rc1059104732@nixpkgs.nixlore.dev>
In-Reply-To: <208180.rc1059063458@nixpkgs.nixlore.dev>
References: <208180@nixpkgs.nixlore.dev> <208180.rc1059063458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208180#discussion_r1059104732
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/wargus/default.nix b/pkgs/games/wargus/default.nix
> @@ -1,27 +1,26 @@
> [...]
> -    url = "https://archive.org/download/warcraft-ii-tides-of-darkness_202105/Warcess.zip";
> -    sha256 = "0yxgvf8xpv1w2bjmny4a38pa3xcdgqckk9abj21ilkc5zqzqmm9b";
> +  dataDownload = requireFile {
> +    message = ''
> +      Provide a Warcraft II CD-ROM image.
> +    '';
> +    name = "WC2BTDP01.iso";
> +    sha256 = "0wc4wqb9afxykah8lq1jw0sl564j5gs1shrr67cflfsaiscr4qxm";

I can't see installing the CD files to the store and staying unfree as possible with a single definition. I can only really see adding a module that references users files as way to manage automating the call to `wartool`.
