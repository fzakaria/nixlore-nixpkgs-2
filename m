From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Wed, 27 Jan 2021 20:56:42 +0000
Message-ID: <110822.rc565627693@nixpkgs.nixlore.dev>
In-Reply-To: <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r565627693
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,121 @@
> [...]
> +            --name ${cfg.name} \
> +            --dns ${cfg.hostname} \
> +            --address ${cfg.address}:${toString cfg.port} \
> +            --provisioner ${cfg.provisioner} \
> +            --password-file ${cfg.passwordFile} \
> +            ${lib.optionalString (cfg.rootFile != null) " --root=${cfg.rootFile} "} \
> +            ${lib.optionalString (cfg.keyFile != null) " --key=${cfg.keyFile} "} \
> +            ${lib.optionalString (cfg.acmeProvisioner != null) "step ca provisioner add ${cfg.acmeProvisioner} --type ACME"}

I tested that this \ thing works locally (especially if the last line is empty) but I would like some confirmation.
