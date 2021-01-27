From: "tashian" <tashian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Wed, 27 Jan 2021 21:18:36 +0000
Message-ID: <110822.rc565640349@nixpkgs.nixlore.dev>
In-Reply-To: <110822.rc565627693@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.rc565627693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r565640349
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

One issue here is that the `--password-file` when passed to `step ca init` will be used both for the first (JWK) provisioner password, and the CA private key password.

Later, when `step-ca` is run with `--password-file`, the file is used to decrypt the intermediate CA private key only. (The JWK provisioner password is supplied by the user when they use that provisioner.)

To avoid identical passwords here, it is recommended that the user do one of the following:
* Supply an additional `--provisioner-password-file` to `step ca init`, for the JWK provisioner (this is probably the option that makes the most sense for you here)
* Change the CA private key password after initializing, using `step certificate change-pass $(step path)/secrets/intermediate_ca_key`
* Change the JWK provisioner password after initializing your PKI, so that it's not the same as the private key pw.
* Or, don't create a JWK provisioner at all and use a different provisioner type (eg. ACME) as the first provisioner. The JWK provisioner is easy for humans to use to make one-off certificates as needed, but there are better options for any sort of automation.

[See this discussion for more context](https://github.com/smallstep/certificates/discussions/427)
