From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: Add gmediarender service
Date: Fri, 13 Jan 2023 11:36:28 +0000
Message-ID: <210469.rc1069298222@nixpkgs.nixlore.dev>
In-Reply-To: <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
References: <210469@nixpkgs.nixlore.dev> <210469.patch.f7668dceb7a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210469#discussion_r1069298222
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/gmediarender.nix b/nixos/modules/services/audio/gmediarender.nix
> @@ -0,0 +1,103 @@
> [...]
> +    systemd = {
> +      packages = [ pkgs.gmrender-resurrect ];
> +      services.gmediarender = {
> +        after = [ "network.target" ];
> +        description = "gmediarender server daemon.";
> +        restartIfChanged = true;
> +        serviceConfig = {
> +          User = "gmediarender";

could this use `DynamicUser` and `ExtraGroups` to get into `audio` instead of static config? static system uid/gids are rather limited, it's good to use dynamic ids if possible. (additional hardening is implied by this as well, so does need testing)
