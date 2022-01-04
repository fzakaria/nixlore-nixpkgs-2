From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 12:50:04 +0000
Message-ID: <153426.rc778056755@nixpkgs.nixlore.dev>
In-Reply-To: <153426.rc778027013@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.rc778027013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778056755
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -194,7 +229,18 @@ in {
>      environment.sessionVariables.LD_LIBRARY_PATH =
>        lib.optional cfg.jack.enable "${cfg.package.jack}/lib";
>  
> +    users = mkIf cfg.systemWide {
> +      users.pipewire = {
> +        uid = config.ids.uids.pipewire;
> +        group = "audio";
> +        extraGroups = optional config.security.rtkit.enable "rtkit";

Alright, I was unsure as both was used in this module, and not using `lib` occurred more often :)
