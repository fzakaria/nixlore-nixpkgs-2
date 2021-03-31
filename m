From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos/sourcehut: init
Date: Wed, 31 Mar 2021 10:48:22 +0000
Message-ID: <113244.rc604792392@nixpkgs.nixlore.dev>
In-Reply-To: <113244.rc604267634@nixpkgs.nixlore.dev>
References: <113244@nixpkgs.nixlore.dev> <113244.rc604267634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113244#discussion_r604792392
X-GitHub-Login: dotlambda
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

I know it is. But now you have to manually add all `sourcehut-*` packages to this option if you want to override one of them.
Why don't we have an option that just accepts the interpreter and then calls `cfg.python.withPackages`. That would not work for adding more packages than in the default setup. Is there any scenario in which that would be needed?
