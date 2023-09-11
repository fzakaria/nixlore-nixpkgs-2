From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bochs: move to by-name hierarchy
Date: Mon, 11 Sep 2023 21:49:38 +0000
Message-ID: <254284.rc1322106979@nixpkgs.nixlore.dev>
In-Reply-To: <254284.rc1322101322@nixpkgs.nixlore.dev>
References: <254284@nixpkgs.nixlore.dev> <254284.rc1322101322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254284#discussion_r1322106979
X-GitHub-Login: AndersonTorres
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

Bochs didn't update their dependencies yet (they are more concerned about optimizing the emulation core), so overriding wxGTK to other version than that specific one will not work.
I considered the "all-packages-mode" but it didn't feel useful.
