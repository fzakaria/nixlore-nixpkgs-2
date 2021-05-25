From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Tue, 25 May 2021 13:20:14 +0000
Message-ID: <124261.rc638780189@nixpkgs.nixlore.dev>
In-Reply-To: <124261.patch.e2703d269756@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev> <124261.patch.e2703d269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#discussion_r638780189
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -52,7 +52,7 @@ in
>  
>      stateVersion = mkOption {
>        type = types.str;
> -      default = cfg.release;
> +      default = warn "system.stateVersion is not set, defaulting to ${cfg.release}. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion." cfg.release;

You have to use `config.warnings` instead. Otherwise, building the manual will always produce a warning while evaluating the default.
But I don't see how that's possible right now because the type would have to be changed to something like `nullOr str` which would break all modules using `system.stateVersion`.
Maybe we can use `mkIf` to override the value and produce a warning if it's set to `null`? That might lead to an infinite recursion though.
