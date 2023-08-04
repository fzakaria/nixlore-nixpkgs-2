From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: add hyprlandSupport feature flag
Date: Fri, 04 Aug 2023 02:18:40 +0000
Message-ID: <247021.rc1283904401@nixpkgs.nixlore.dev>
In-Reply-To: <247021.rc1283870387@nixpkgs.nixlore.dev>
References: <247021@nixpkgs.nixlore.dev> <247021.rc1283870387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247021#discussion_r1283904401
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/default.nix b/pkgs/applications/misc/waybar/default.nix
> @@ -65,6 +66,12 @@ stdenv.mkDerivation rec {
>      )
>    '';
>  
> +  # Patch for workspaces support in wlr/workspaces
> +  # See https://wiki.hyprland.org/Useful-Utilities/Status-Bars/#waybar
> +  postPatch = lib.optionalString hyprlandSupport ''
> +    sed -i -e 's/zext_workspace_handle_v1_activate(workspace_handle_);/const std::string command = "hyprctl dispatch workspace " + name_;\n\tsystem(command.c_str());/g' src/modules/wlr/workspace_manager.cpp

Alright, that makes more sense. Thanks for the clarity. I was thinking about it a bit more since my comment and that was something that popped into my head.
