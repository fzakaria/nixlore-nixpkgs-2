From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 28 Aug 2021 12:42:01 +0000
Message-ID: <130380.rc697865269@nixpkgs.nixlore.dev>
In-Reply-To: <130380.rc697862715@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.rc697862715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r697865269
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/about/fix-paths.patch b/pkgs/desktops/pantheon/apps/switchboard-plugs/about/fix-paths.patch
> @@ -1,26 +1,33 @@
> [...]
> +             update_button.clicked.connect (() => {
> +@@ -147,7 +147,7 @@ public class About.OperatingSystemView : Gtk.Grid {
> +         settings_restore_button.clicked.connect (settings_restore_clicked);
> 
> -         var bug_button = new Gtk.Button.with_label (_("Report a Problem"));
>           bug_button.clicked.connect (() => {
>  -            var appinfo = new GLib.DesktopAppInfo ("io.elementary.feedback.desktop");
>  +            var appinfo = new GLib.DesktopAppInfo ("@elementary_feedback@/bin/io.elementary.feedback.desktop");

Seems that changing this to `var appinfo = new GLib.DesktopAppInfo ("@elementary_feedback@/share/applications/io.elementary.feedback.desktop");` won't make the situation better even I have `pantheon.elementary-feedback` in my `environment.systemPackages`. I will drop this (Without this patch, when clicking Send Feedback in the plug, the elementary-feedback app instead of the NixOS website should open if you have it in your `environment.systemPackages`).
