From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca
Date: Thu, 19 Nov 2020 15:53:50 +0000
Message-ID: <97225.rc526996986@nixpkgs.nixlore.dev>
In-Reply-To: <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
References: <97225@nixpkgs.nixlore.dev> <97225.patch.b9fc56839041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97225#discussion_r526996986
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,76 @@
> [...]
> +          touch ${cfg.dataDir}/ca-is-init
> +        fi
> +        step-ca $(step path)/config/ca.json --password-file ${cfg.passwordFile}
> +      '';
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecReload = "/run/current-system/sw/bin/kill -HUP $MAINPID";
> +        PIDFile = "step-ca.pid";

Another nit, but this should be unnecessary for `Type = simple` services. Users can explicitly enable this by manually specifying `systemd.services.step-ca.serviceConfig.PIDFile` in their NixOS configuration instead.
