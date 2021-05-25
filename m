From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/version: Warn about using the default of system.stateVersion
Date: Tue, 25 May 2021 14:38:33 +0000
Message-ID: <124261.rc638851779@nixpkgs.nixlore.dev>
In-Reply-To: <124261.rc638780189@nixpkgs.nixlore.dev>
References: <124261@nixpkgs.nixlore.dev> <124261.rc638780189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124261#discussion_r638851779
X-GitHub-Login: dasJ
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

I could create a warning when `options.system.stateVersion.highestPrio` is equal to `1500`, what about that?
