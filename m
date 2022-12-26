From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Mon, 26 Dec 2022 09:00:23 +0000
Message-ID: <203221.rc1057146346@nixpkgs.nixlore.dev>
In-Reply-To: <203221@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#discussion_r1057146346
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/sway.nix b/nixos/modules/programs/sway.nix
> @@ -133,8 +134,17 @@ in {
> [...]
>      };
> -    security.polkit.enable = true;
> -    security.pam.services.swaylock = {};
> +    security = {
> +      wrappers.sway = {
> +        program = "sway-setcap";
> +        source = "${swayPackage.unwrapped}/bin/sway";
> +        capabilities = "cap_sys_nice+ep";

Due to how these wrappers within NixOS work we'll need an additional patch for sway where the ambient capability is dropped. Otherwise applications like steam won't start since they expect no capabilities at all.
I did this by adding a oneliner within `set_rr_scheduling()`:
```
prctl(PR_CAP_AMBIENT, PR_CAP_AMBIENT_CLEAR_ALL, 0, 0, 0);
```
this will also require an include of `<sys/prctl.h>`.
