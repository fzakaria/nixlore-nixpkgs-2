From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: add hyprlandSupport feature flag
Date: Fri, 04 Aug 2023 02:17:23 +0000
Message-ID: <247021.rc1283903685@nixpkgs.nixlore.dev>
In-Reply-To: <247021.rc1283870387@nixpkgs.nixlore.dev>
References: <247021@nixpkgs.nixlore.dev> <247021.rc1283870387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247021#discussion_r1283903685
X-GitHub-Login: AndersonTorres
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

> anything that can cause conflicts in a git diff will cause a patch to fail.

That is precisely the idea.
You, or for that matter @jtbx, is manipulating a piece of C++ code. 
~~If~~ _When_ the upstream changes the code, this sed one-liner will not fail, rather will silently continue, basically acting as a NOOP. Certainly this is not intended, and will be a source of heisenbugs.

On the other hand the patch file **will** fail, forcing him (or anyone that updates the package) to review the code.

Also, this is not really a sed one liner - it changes one line by other two. It looks like a job for a true patch file.
