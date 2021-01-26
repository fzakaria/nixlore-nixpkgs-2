From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 14:55:22 +0000
Message-ID: <110822.rc564573654@nixpkgs.nixlore.dev>
In-Reply-To: <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564573654
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +  options = {
> +    services.step-ca = {
> +      enable = lib.mkEnableOption "Step CA PKI Server.";
> +      stateDir = lib.mkOption {
> +        type = lib.types.str;
> +        default = "step-ca";
> +        description = "Directory name in /var/lib/ to store Step CA Service data";
> +      };

Maybe remove this option entirely? I think it's rarely, if ever, going to be changed.
