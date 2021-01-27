From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Wed, 27 Jan 2021 21:25:47 +0000
Message-ID: <110822.rc565644913@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc565627693@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc565627693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r565644913
X-GitHub-Login: tashian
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

Also, Moritz, I'm happy to jump onto a video chat with you if you want to go through any of this together. You can reach me at carl at smallstep.com, or find our team [on Gitter](https://gitter.im/smallstep/community) to chat realtime — we are usually around during weekdays, Pacific Time.
