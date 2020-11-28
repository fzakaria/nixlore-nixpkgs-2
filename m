From: "cireu" <cireu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add fcitx5
Date: Sat, 28 Nov 2020 09:38:18 +0000
Message-ID: <104658.rc532011216@nixpkgs.nixlore.dev>
In-Reply-To: <104658.patch.14227a94b2a4@nixpkgs.nixlore.dev>
References: <104658@nixpkgs.nixlore.dev> <104658.patch.14227a94b2a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104658#discussion_r532011216
X-GitHub-Login: cireu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/fcitx5.nix b/nixos/modules/i18n/input-method/fcitx5.nix
> @@ -0,0 +1,33 @@
> [...]
> +          '';
> +        };
> +      };
> +    };
> +
> +    config = mkIf (im.enabled == "fcitx5") {
> +      i18n.inputMethod.package = fcitx5Package;
> +

Maybe need a `environment.profileRelativeSessionVariables` entry for env var `FCITX_ADDON_DIRS` to load any fcitx5 plugin.

```
environment.profileRelativeSessionVariables = {
  FCITX_ADDON_DIRS = [ "/lib/fcitx5" ];
};
```
