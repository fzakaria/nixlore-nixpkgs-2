From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: remove download of data files
Date: Sun, 01 Jan 2023 15:15:19 +0000
Message-ID: <208180.rc1059764596@nixpkgs.nixlore.dev>
In-Reply-To: <208180.rc1059063458@nixpkgs.nixlore.dev>
References: <208180@nixpkgs.nixlore.dev> <208180.rc1059063458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208180#discussion_r1059764596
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

Here's what I've got at the moment: https://github.com/anund/nixpkgs/commit/4336d0fd3fbb74a1cc9602d4883fe185d59e5b37

If I build and run that version of staratgus + wargus without the overrides I get a version that requires a user to extract game data themselves. When I attempt to do so wargus generates a few different errors. As I'm not familiar with the package I can't distinguish the package is now broken from making mistakes manually invoking wartool/wargus.

Rephrasing my question: What is the list of commands I should be able to run to get a working copy of wargus without the disk installed as part of the nixpkgs definition?
