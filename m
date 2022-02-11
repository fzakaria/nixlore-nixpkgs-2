From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: init at 97.0-2
Date: Fri, 11 Feb 2022 19:33:00 +0000
Message-ID: <151439.rc804947580@nixpkgs.nixlore.dev>
In-Reply-To: <151439.patch.82a7fac5af97@nixpkgs.nixlore.dev>
References: <151439@nixpkgs.nixlore.dev> <151439.patch.82a7fac5af97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151439#discussion_r804947580
X-GitHub-Login: mweinelt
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

```suggestion
  };
  librewolf-wayland = wrapFirefox librewolf-unwrapped { forceWayland = true; };
```

A wayland variant would be appreciated.
