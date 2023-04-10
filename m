From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pufferpanel: init
Date: Mon, 10 Apr 2023 18:22:31 +0000
Message-ID: <225274.rc1161962582@nixpkgs.nixlore.dev>
In-Reply-To: <225274.patch.4bbe09068aef@nixpkgs.nixlore.dev>
References: <225274@nixpkgs.nixlore.dev> <225274.patch.4bbe09068aef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225274#discussion_r1161962582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pufferpanel.nix b/nixos/modules/services/misc/pufferpanel.nix
> @@ -0,0 +1,401 @@
> [...]
> +      PUFFER_DAEMON_ENABLE = lib.boolToString cfg.daemon.enable;
> +    }
> +    //
> +    lib.optionalAttrs cfg.panel.enable {
> +      PUFFER_PANEL_REGISTRATIONENABLED = boolToStringOrNull cfg.panel.registrationEnabled;
> +    }
> +    //
> +    lib.optionalAttrs cfg.daemon.enable {

```suggestion
    } // lib.optionalAttrs cfg.panel.enable {
      PUFFER_PANEL_REGISTRATIONENABLED = boolToStringOrNull cfg.panel.registrationEnabled;
    } // lib.optionalAttrs cfg.daemon.enable {
```
