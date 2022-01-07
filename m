From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wireplumber: init, add NixOS module
Date: Fri, 07 Jan 2022 01:05:38 +0000
Message-ID: <150548.rc779965005@nixpkgs.nixlore.dev>
In-Reply-To: <150548@nixpkgs.nixlore.dev>
References: <150548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150548#discussion_r779965005
X-GitHub-Login: jtojnar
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

This creates two different ways to set the session manager. Given that pipewire itself is not configured in any way by this, I think it might be cleanest to just install each session manager individually in its own module. This kind of de-duplication feels forced to me anyway.
