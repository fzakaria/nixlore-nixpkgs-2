From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: init at 97.0-2
Date: Sat, 12 Feb 2022 18:34:06 +0000
Message-ID: <151439.rc805190506@nixpkgs.nixlore.dev>
In-Reply-To: <151439.rc804947580@nixpkgs.nixlore.dev>
References: <151439@nixpkgs.nixlore.dev> <151439.rc804947580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151439#discussion_r805190506
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25717,6 +25717,13 @@ with pkgs;
> [...]
>    };
>  
> +  librewolf-unwrapped = firefoxPackages.librewolf;
> +
> +  librewolf = wrapFirefox librewolf-unwrapped {
> +    inherit (librewolf-unwrapped) extraPrefsFiles extraPoliciesFiles;
> +    libName = "librewolf";
> +  };

Added the wayland variant
