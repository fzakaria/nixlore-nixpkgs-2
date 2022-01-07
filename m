From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 02:09:20 +0000
Message-ID: <150548.rc779984046@nixpkgs.nixlore.dev>
In-Reply-To: <150548.rc779965005@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev> <150548.rc779965005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r779984046
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -58,6 +58,19 @@ in {
>          '';
>        };
>  
> +      sessionManager = {
> +        enable = mkEnableOption "pipewire session manager";
> +
> +        package = mkOption {

The idea was to have a working session manager by default and not require looking where it needs to be disabled when switching to a different one. Granted, it is a bit redundant if media-session is going to be removed as soon as wireplumber is usable.
