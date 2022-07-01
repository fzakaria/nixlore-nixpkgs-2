From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trackma: init at 0.8.4
Date: Fri, 01 Jul 2022 00:58:42 +0000
Message-ID: <179715.rc911539688@nixpkgs.nixlore.dev>
In-Reply-To: <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
References: <179715@nixpkgs.nixlore.dev> <179715.patch.a2403ed37f4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179715#discussion_r911539688
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -11194,6 +11194,12 @@ with pkgs;
> [...]
>    toybox = callPackage ../tools/misc/toybox { };
>  
> +  trackma = callPackage ../tools/misc/trackma { };
> +
> +  trackma-curses = callPackage ../tools/misc/trackma { withCurses = true; };
> +
> +  trackma-gtk = callPackage ../tools/misc/trackma { withGtk = true; };
> +

```suggestion
  trackma-curses = trackma.override { withCurses = true; };
  trackma-gtk =  trackma.override { withGtk = true; };

```
