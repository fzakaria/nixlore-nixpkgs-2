From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cmake: 3.22.3 -> 3.23.2
Date: Tue, 21 Jun 2022 06:51:02 +0000
Message-ID: <178206.rc902222771@nixpkgs.nixlore.dev>
In-Reply-To: <178206.patch.fc881d3a4b26@nixpkgs.nixlore.dev>
References: <178206@nixpkgs.nixlore.dev> <178206.patch.fc881d3a4b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178206#discussion_r902222771
X-GitHub-Login: bjornfor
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

I'm not sure I agree that `uiToolkits` list instead of booleans is a cleaner interface, but no strong feelings. But, more importantly, it seems the current implementation doesn't warn the user of typos, which I think is bad UX. Please check uidToolkits for valid elements?
