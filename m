From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sddm: use attrs instead of plain text
Date: Sun, 27 Dec 2020 22:30:52 +0000
Message-ID: <107724.rc549171761@nixpkgs.nixlore.dev>
In-Reply-To: <107724.patch.8ae4f3c5f0d4@nixpkgs.nixlore.dev>
References: <107724@nixpkgs.nixlore.dev> <107724.patch.8ae4f3c5f0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107724#discussion_r549171761
X-GitHub-Login: aanderse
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

It evaluates to the exact same thing (I believe), but for consistency you may want to use:
```
cfgFile = (pkgs.formats.ini { }).generate "sddm.conf" (lib.recursiveUpdate defaultConfig cfg.settings);
```
