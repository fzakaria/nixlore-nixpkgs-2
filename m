From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak: Fix launching flatpaks with `DBusActivatable=true`
Date: Mon, 02 Oct 2023 23:17:20 +0000
Message-ID: <222678.rc1343249534@nixpkgs.nixlore.dev>
In-Reply-To: <222678.rc1339320175@nixpkgs.nixlore.dev>
References: <222678@nixpkgs.nixlore.dev> <222678.rc1339320175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222678#discussion_r1343249534
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/flatpak/binary-path.patch b/pkgs/development/libraries/flatpak/binary-path.patch
> @@ -0,0 +1,29 @@
> [...]
> +-        flatpak = FLATPAK_BINDIR "/flatpak";
> ++      if (g_str_has_suffix (name, ".service"))
> ++      {
> ++        flatpak = "/run/current-system/sw/bin/flatpak";
> ++      } else {
> ++        if ((flatpak = g_getenv ("FLATPAK_BINARY")) == NULL)
> ++          flatpak = "flatpak";
> ++      }

someone could symlink that but hopefully no one will ever do that



Copying the patch here incase it's needed in the future.

```patch
diff --git a/common/flatpak-dir.c b/common/flatpak-dir.c
index 2f80a70f..f36c1c2e 100644
--- a/common/flatpak-dir.c
+++ b/common/flatpak-dir.c
@@ -7592,8 +7592,11 @@ export_desktop_file (const char         *app,
       g_key_file_remove_key (keyfile, groups[i], "X-GNOME-Bugzilla-ExtraInfoScript", NULL);
 
       new_exec = g_string_new ("");
-      if ((flatpak = g_getenv ("FLATPAK_BINARY")) == NULL)
-        flatpak = FLATPAK_BINDIR "/flatpak";
+      g_autoptr(GFile) nixos = g_file_new_for_path("/etc/NIXOS");
+      if (g_file_query_exists (nixos, cancellable) && g_str_has_suffix (name, ".service"))
+            flatpak = "/run/current-system/sw/bin/flatpak";
+      else if ((flatpak = g_getenv ("FLATPAK_BINARY")) == NULL)
+            flatpak = "flatpak";
 
       g_string_append_printf (new_exec,
                               "%s run --branch=%s --arch=%s",
@@ -8939,7 +8942,7 @@ flatpak_dir_deploy (FlatpakDir          *self,
                                        error))
         return FALSE;
       if ((flatpak = g_getenv ("FLATPAK_BINARY")) == NULL)
-        flatpak = FLATPAK_BINDIR "/flatpak";
+        flatpak = "flatpak";
 
       bin_data = g_strdup_printf ("#!/bin/sh\nexec %s run --branch=%s --arch=%s %s \"$@\"\n",
                                   flatpak, escaped_branch, escaped_arch, escaped_app);
```
