From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca
Date: Thu, 19 Nov 2020 15:27:24 +0000
Message-ID: <97225.rc526975975@nixpkgs.nixlore.dev>
In-Reply-To: <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev> <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225#discussion_r526975975
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,76 @@
> [...]
> +               --password-file ${cfg.passwordFile}
> +          touch ${cfg.dataDir}/ca-is-init
> +        fi
> +        step-ca $(step path)/config/ca.json --password-file ${cfg.passwordFile}
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecReload = "/run/current-system/sw/bin/kill -HUP $MAINPID";

Specifying the exact package is preferred instead of relying on a global path.

```suggestion
        ExecReload  = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
```
