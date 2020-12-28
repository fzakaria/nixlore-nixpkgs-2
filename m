From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: use attrs instead of plain text
Date: Mon, 28 Dec 2020 09:32:30 +0000
Message-ID: <107724.rc549279305@nixpkgs.nixlore.dev>
In-Reply-To: <107724.rc549171761@nixpkgs.nixlore.dev>
References: <107724@nixpkgs.nixlore.dev> <107724.rc549171761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107724#discussion_r549279305
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -1,97 +1,92 @@
> [...]
> +      Session = autoLoginSessionName;
> +      Relogin = cfg.autoLogin.relogin;
> +    };
> +  };
>  
> -  autoLoginSessionName = dmcfg.sessionData.autologinSession;
> +  cfgFile =
> +    pkgs.writeText "sddm.conf" (lib.generators.toINI { } (lib.recursiveUpdate defaultConfig cfg.settings));

It is the same but for consistency, your way is better. Fixed.
