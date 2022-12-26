From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.7 -> 1.8
Date: Mon, 26 Dec 2022 17:52:46 +0000
Message-ID: <203221.rc1057309352@nixpkgs.nixlore.dev>
In-Reply-To: <203221.rc1057146346@nixpkgs.nixlore.dev>
References: <203221@nixpkgs.nixlore.dev> <203221.rc1057146346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203221#discussion_r1057309352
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

> What? Why? Shouldn't sway already do that itself?

Sway expects `CAP_SYS_NICE` to be set on the binary. However this doesn't work with the way NixOS builds its binaries. Therefore NixOS employs the wrapper infrastructure, which raises the required capability to the ambient set so started processes inherit the capability. Which also means that as long as the capability remains in the ambient set, all programs started by sway will also have the capability in their ambient set. This doesn't work with jails like bubblewrap or the separation enforced by steam (which will refuse to start as long as a capability is in its ambient set). Since no other distribution requires the wrapper architecture employed by NixOS, this is a NixOS specific problem and should be fixed via a NixOS specific patch.
