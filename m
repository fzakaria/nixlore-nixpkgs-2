From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: move to by-name hierarchy
Date: Mon, 11 Sep 2023 21:41:47 +0000
Message-ID: <254284.rc1322101322@nixpkgs.nixlore.dev>
In-Reply-To: <254284.patch.9207ab17a8e8@nixpkgs.nixlore.dev>
References: <254284@nixpkgs.nixlore.dev> <254284.patch.9207ab17a8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254284#discussion_r1322101322
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bochs/package.nix b/pkgs/by-name/bo/bochs/package.nix
> @@ -3,20 +3,20 @@
> [...]
> -, libobjc
>  , libtool
>  , ncurses
>  , pkg-config
>  , readline
>  , wget
> -, wxGTK
> +, wxGTK32

Oh this is actually a bit concerning. This is a breaking change because `.override { wxGTX = ...; }` doesn't work anymore. I don't think we should make these changes until we have a better story for that, even if this allows removing definitions from `all-packages.nix`.

Note that even if you need custom arguments, you can still use the `pkgs/by-name` directory.
