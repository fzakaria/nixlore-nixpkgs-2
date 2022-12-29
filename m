From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wargus: remove download of data files
Date: Thu, 29 Dec 2022 18:45:38 +0000
Message-ID: <208180.rc1059102375@nixpkgs.nixlore.dev>
In-Reply-To: <208180.rc1059063458@nixpkgs.nixlore.dev>
References: <208180@nixpkgs.nixlore.dev> <208180.rc1059063458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208180#discussion_r1059102375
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

I've been digging around for one and I'm really not sure at this point. Here's what I've pulled out so far:

Wargus assumes `${out}/share/games/stratagus/wargus` will have the game files needed. If currently gets that path via a fall back to `CMAKE_INSTALL_PREFIX/share/games/stratagus/wargus`. ([see usage](https://github.com/Wargus/wargus/blob/10084d85db36c3669da493a2bf5ba2143a4d4791/wargus.c#L68-L70) and [cmake definition](https://github.com/Wargus/wargus/blob/560192cced1b45998ebf870cc33d1dd348ec77e0/CMakeLists.txt#L154) + [fallback](https://github.com/Wargus/wargus/blob/560192cced1b45998ebf870cc33d1dd348ec77e0/CMakeLists.txt#L216)) 

The default install without game files writes files to `SHAREDIR` (`${out}/share/games/stratagus/wargus`). 

`wartool` is happy used to supply various versions the warcraft 2 files from expansion or non-expansion 'capable' export folders. It's also happy to be told it's output path.

A threads that might lead to a solution:
- configure wargus to compile in a reference to somewhere in `/var/` by default and user configurable by override.
