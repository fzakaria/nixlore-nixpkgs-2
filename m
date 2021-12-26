From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nordzy-icon-theme: init at unstable-2021-12-14
Date: Sun, 26 Dec 2021 13:03:38 +0000
Message-ID: <150488.rc775239706@nixpkgs.nixlore.dev>
In-Reply-To: <150488.rc775030801@nixpkgs.nixlore.dev>
References: <150488@nixpkgs.nixlore.dev> <150488.rc775030801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150488#discussion_r775239706
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/nordzy-icon-theme/default.nix b/pkgs/data/icons/nordzy-icon-theme/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "alvatip";
> +    repo = "Nordzy-icon";
> +    rev = "5c247a4f19cf9849615631d1bf77727b945b634e";
> +    sha256 = "Jqn5CF80xlYJ7H4qI1VEj91vcKPPoMXP5+sPs0ksiC4=";
> +  };
> +
> +  nativeBuildInputs = [ gtk3 ];

Maybe we want to keep `gtk3` in `nativeBuildInputs`, run `gtk-update-icon-cache` and also set `dontDropIconThemeCache = true;`? In this way the `gtk3` setup hook will not remove those `icon-theme.cache` files.
