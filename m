From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cmake: 3.22.3 -> 3.23.2
Date: Wed, 22 Jun 2022 01:27:21 +0000
Message-ID: <178206.rc903196914@nixpkgs.nixlore.dev>
In-Reply-To: <178206.rc902222771@nixpkgs.nixlore.dev>
References: <178206@nixpkgs.nixlore.dev> <178206.rc902222771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178206#discussion_r903196914
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/cmake/default.nix b/pkgs/development/tools/build-managers/cmake/default.nix
> @@ -20,18 +20,21 @@
> [...]
> -, withQt5 ? false
> -, buildDocs ? (!isBootstrap && (useNcurses || withQt5))
> +, uiToolkits ? [] # can contain "ncurses" and/or "qt5"
> +, buildDocs ? !(isBootstrap || (uiToolkits == []))
>  }:
>  
> +let
> +  cursesUI = lib.elem "ncurses" uiToolkits;

My "strong feeling", to be honest, is the lack of consistency: `useNcurses` and `withQt` are completely differentm and it betrays completely the idea they should convey.

Ok, I will implement this as an assertion.
