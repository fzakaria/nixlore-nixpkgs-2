From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: add hyprlandSupport feature flag
Date: Fri, 04 Aug 2023 02:37:27 +0000
Message-ID: <247021.rc1283913918@nixpkgs.nixlore.dev>
In-Reply-To: <247021.patch.1ec4676be4bd@nixpkgs.nixlore.dev>
References: <247021@nixpkgs.nixlore.dev> <247021.patch.1ec4676be4bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247021#discussion_r1283913918
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/waybar/hyprland.diff b/pkgs/applications/misc/waybar/hyprland.diff
> @@ -0,0 +1,12 @@
> [...]
> ++++ b/src/modules/wlr/workspace_manager.cpp
> +@@ -523,7 +523,8 @@
> +   if (action.empty())
> +     return true;
> +   else if (action == "activate") {
> +-    zext_workspace_handle_v1_activate(workspace_handle_);
> ++    const std::string command = "hyprctl dispatch workspace " + name_;
> ++	system(command.c_str());

Too much whitespace, I suppose.

```suggestion
-    zext_workspace_handle_v1_activate(workspace_handle_);
+    const std::string command = "hyprctl dispatch workspace " + name_;
+    system(command.c_str());
```
