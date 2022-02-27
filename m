From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/opensnitch: Add options to configure daemon
Date: Sun, 27 Feb 2022 17:10:43 +0000
Message-ID: <161492.rc815467183@nixpkgs.nixlore.dev>
In-Reply-To: <161492.patch.0cfcbbbe59cb@nixpkgs.nixlore.dev>
References: <161492@nixpkgs.nixlore.dev> <161492.patch.0cfcbbbe59cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161492#discussion_r815467183
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/opensnitch.nix b/nixos/modules/services/security/opensnitch.nix
> @@ -3,22 +3,122 @@
> [...]
> +        '';
> +      };
>      };
>    };
> 
>    config = mkIf cfg.enable {
> 
> +    services.opensnitch.settings = mapAttrs (_: v: mkDefault v) (builtins.fromJSON (builtins.readFile "${pkgs.opensnitch}/etc/default-config.json"));

```suggestion
    # pkg.opensnitch is referred to elsewhere in the module so we don't need to worry about it being garbage collected
    services.opensnitch.settings = mapAttrs (_: v: mkDefault v) (builtins.fromJSON (builtins.unsafeDiscardStringContext (builtins.readFile "${pkgs.opensnitch}/etc/default-config.json")));
```

Sorry @onny.

Seeing that error makes sense to me - see explanation [here](https://discourse.nixos.org/t/not-allowed-to-refer-to-a-store-path-error/5226/4). But I don't get that error... :confused:

Try this instead and let me know.
