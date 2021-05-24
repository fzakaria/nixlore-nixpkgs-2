From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Mon, 24 May 2021 14:20:26 +0000
Message-ID: <124261.rc637980605@nixpkgs.nixlore.dev>
In-Reply-To: <124261.patch.e2703d269756@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev> <124261.patch.e2703d269756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#discussion_r637980605
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -52,7 +52,7 @@ in
>  
>      stateVersion = mkOption {
>        type = types.str;
> -      default = cfg.release;
> +      default = warn "system.stateVersion is not set, defaulting to ${cfg.release}" cfg.release;

```suggestion
      default = warn "system.stateVersion is not set, defaulting to ${cfg.release}. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion." cfg.release;
```
