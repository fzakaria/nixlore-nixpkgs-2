From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox-pmos-mobile: init at -pmos-2.2.0
Date: Sat, 01 May 2021 18:07:12 +0000
Message-ID: <121356.rc624544399@nixpkgs.nixlore.dev>
In-Reply-To: <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
References: <121356@nixpkgs.nixlore.dev> <121356.patch.e7694bd1f06c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121356#discussion_r624544399
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix b/pkgs/applications/networking/browsers/firefox-pmos-mobile/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +  };
> +
> +  # AutoConfig (forced configs)
> +  extraPrefs = builtins.readFile "${mobile-config-firefox}/mobile-config-autoconfig.js";
> +
> +  extraPolicies = let
> +    policies = (builtins.fromJSON (builtins.readFile "${mobile-config-firefox}/policies.json")).policies;
> +  in if keepHomepage then lib.filterAttrs (k: v: k != "Homepage") policies else policies;

Isn't this IFD? I thought nixpkgs and hydra was against that.
Maybe the files could be copied into the tree
