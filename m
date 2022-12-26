From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Mon, 26 Dec 2022 16:24:34 +0000
Message-ID: <203221.rc1057290712@nixpkgs.nixlore.dev>
In-Reply-To: <203221.rc1057146346@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev> <203221.rc1057146346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#discussion_r1057290712
X-GitHub-Login: primeos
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

Thanks for the heads-up. I'll need to take a closer look at that (I haven't tested the capabilities part yet).

Looking at your implementation (https://github.com/swaywm/sway/pull/6994/files#diff-055d9d833b1db9e8fa249150a4d00918c36e78fb9e2e130e5663a4a6d73cbd07R13), the children/forked processes set the scheduling priority to 0 but AFAIK that shouldn't require the capability as the priority is decreased (by increasing the value). We therefore currently don't set the capability as inheritable so the forked processes shouldn't inherit any capabilities but I didn't check that either yet (maybe the NixOS abstraction for wrappers does interfere with that).
