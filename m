From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: add systemWide option
Date: Tue, 04 Jan 2022 11:57:46 +0000
Message-ID: <153426.rc778027013@nixpkgs.nixlore.dev>
In-Reply-To: <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
References: <153426@nixpkgs.nixlore.dev> <153426.patch.7678a5848c05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153426#discussion_r778027013
X-GitHub-Login: jtojnar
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

Please use `lib.` prefix. The `with` should really be removed as it makes everything confusing.
