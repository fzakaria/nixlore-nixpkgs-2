From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/step-ca: Declarative step-ca service
Date: Wed, 17 Feb 2021 12:01:31 +0000
Message-ID: <112322.rc577554686@nixpkgs.nixlore.dev>
In-Reply-To: <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
References: <112322@nixpkgs.nixlore.dev> <112322.patch.01b1ddfa7019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112322#discussion_r577554686
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,125 @@
> [...]
> +            '';
> +          }
> +        ];
> +
> +      systemd.packages = [ cfg.package ];
> +
> +      # configuration file indirection is needed to support reloading
> +      environment.etc."smallstep-ca.json".source = configFile;

```suggestion
      environment.etc."smallstep/ca.json".source = configFile;
```

This would allow users to copy certificates from `$STEPPATH/config` to `/etc/smallstep` if they prefer, removing the need to rewrite paths in `ca.json`.
