From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pop-os-shell: init at 1.1.0
Date: Tue, 22 Dec 2020 15:57:10 +0000
Message-ID: <104160.rc547357616@nixpkgs.nixlore.dev>
In-Reply-To: <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
References: <104160@nixpkgs.nixlore.dev> <104160.patch.b4f8e0120472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104160#discussion_r547357616
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch b/pkgs/desktops/gnome-3/extensions/pop-os-shell/fix-gjs.patch
> @@ -0,0 +1,67 @@
> [...]
> +--- a/src/panel_settings.ts
> ++++ b/src/panel_settings.ts
> +@@ -323,7 +323,7 @@ function color_selector(ext: Ext, menu: any) {
> +     color_selector_item.add_child(color_button);
> +     color_button.connect('button-press-event', () => {
> +         let path = Me.dir.get_path() + "/color_dialog/main.js";
> +-        let resp = GLib.spawn_command_line_async(`gjs ${path}`);
> ++        let resp = GLib.spawn_command_line_async(`exec .${path}`);

You need the same here:

```suggestion
+        let resp = GLib.spawn_command_line_async(path);
```
