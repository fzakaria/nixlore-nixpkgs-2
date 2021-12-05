From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.ncurses: mark as broken
Date: Sun, 05 Dec 2021 12:12:00 +0000
Message-ID: <148629.rc762553360@nixpkgs.nixlore.dev>
In-Reply-To: <148629@nixpkgs.nixlore.dev>
References: <148629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148629#discussion_r762553360
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/patches/KEY_EVENT-ncurses-6.3.patch b/pkgs/development/haskell-modules/patches/KEY_EVENT-ncurses-6.3.patch
> @@ -0,0 +1,27 @@
> [...]
> ++++ b/lib/UI/NCurses/Enums.chs
> +@@ -195,7 +195,11 @@ enum hsncurses_Key
> + , hsncurses_KEY_UNDO = KEY_UNDO
> + , hsncurses_KEY_MOUSE = KEY_MOUSE
> + , hsncurses_KEY_RESIZE = KEY_RESIZE
> ++#ifdef KEY_EVENT
> ++/* removed in ncurses-6.3 */
> + , hsncurses_KEY_EVENT = KEY_EVENT

Seems like we got lucky and `KEY_EVENT` isn't actually used anywhere.
