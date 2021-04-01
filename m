From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Thu, 01 Apr 2021 03:15:07 +0000
Message-ID: <113244.rc605348689@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc604267634@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc604267634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r605348689
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/sourcehut/default.nix b/nixos/modules/services/misc/sourcehut/default.nix
> @@ -0,0 +1,200 @@
> [...]
> +        Address to bind to.
> +      '';
> +    };
> +
> +    python = mkOption {
> +      internal = true;
> +      type = types.package;
> +      default = python;

Looking back through it, seems it was originally meant to be an internal hook for the python environment that adopts whatever `pkgs.sourcehut.python` has, not really an override or exposed to users.
