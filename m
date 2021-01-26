From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/step-ca: Adding module for step-ca.
Date: Tue, 26 Jan 2021 14:43:00 +0000
Message-ID: <110822.rc564563715@nixpkgs.nixlore.dev>
In-Reply-To: <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
References: <110822@nixpkgs.nixlore.dev> <110822.patch.ddd8849c8273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110822#discussion_r564563715
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
> @@ -0,0 +1,113 @@
> [...]
> +      port = lib.mkOption {
> +        type = lib.types.port;
> +        default = 8443;
> +        description = "Port to listen on.";
> +      };
> +      passwordFile = lib.mkOption {
> +        type = lib.types.path;
> +        default = null; # TODO test this

I'd recommend `/run/keys/smallstep-password`. It follows what many other modules do in similar situations. If you're curious, try running `rg -A 5 'passwordFile = mkOption \{'` in the nixpkgs repository.
