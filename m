From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sddm: enable Wayland support
Date: Tue, 03 Oct 2023 10:05:02 +0000
Message-ID: <242009.rc1343849431@nixpkgs.nixlore.dev>
In-Reply-To: <242009.patch.76917ca3ae8f@nixpkgs.nixlore.dev>
References: <242009@nixpkgs.nixlore.dev> <242009.patch.76917ca3ae8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242009#discussion_r1343849431
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/sddm.nix b/nixos/modules/services/x11/display-managers/sddm.nix
> @@ -33,6 +33,8 @@ let
>  
>        # Implementation is done via pkgs/applications/display-managers/sddm/sddm-default-session.patch
>        DefaultSession = optionalString (dmcfg.defaultSession != null) "${dmcfg.defaultSession}.desktop";
> +
> +      DisplayServer = if cfg.wayland.enable then "wayland" else "x11";

This makes it unnecessarily hard to use the x11-user greeter.
