From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wlroots_0_16: init at 0.16
Date: Fri, 18 Nov 2022 23:03:15 +0000
Message-ID: <201453.rc1026961963@nixpkgs.nixlore.dev>
In-Reply-To: <201453.rc1026369646@nixpkgs.nixlore.dev>
References: <201453@nixpkgs.nixlore.dev> <201453.rc1026369646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201453#discussion_r1026961963
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix
> @@ -0,0 +1,135 @@
> [...]
> +, nixosTests
> +
> +, enableXWayland ? true
> +, xwayland ? null
> +}:
> +
> +let
> +  generic = { version, hash, extraBuildInputs ? [ ], extraNativeBuildInputs ? [ ], extraPatch ? "" }:

Having a separate file (e.g., `generic.nix`) might indeed be more common in Nixpkgs. I'm fine with it either way though. One technical reason against the current approach is that `generic` isn't accessible (could be useful for overriding and packaging other versions in overlays, etc. but it isn't required and one cannot rely on it anyway since we might perform breaking changes in the future - so it might actually be for the best that it isn't accessible). Anyway, we could also change this at any point in the future so unless there are good (technical) arguments for a different approach I'd leave it up to @peterhoeg for now.

The current version LGTM - I'll do a proper review tomorrow (or rather later today... :o :D).
