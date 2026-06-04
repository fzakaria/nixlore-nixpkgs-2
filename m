From: "io12" <io12@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kodi on flatpak show the wrong localtime
Date: Thu, 04 Jun 2026 23:07:28 +0000
Message-ID: <238386.c4626755539@nixpkgs.nixlore.dev>
In-Reply-To: <238386@nixpkgs.nixlore.dev>
References: <238386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238386#issuecomment-4626755539
X-GitHub-Login: io12
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still having this issue, but this patch fixes it. The issue is the `tzdir` from the `TZDIR` is `/nix/store/.../share/zoneinfo` and `/etc/localtime` is a symlink to `/etc/zoneinfo/...`, so the `g_str_has_prefix()` check fails. Taking the `realpath()` of the symlink target points inside `/nix/store/.../share/zoneinfo` which makes the check pass.

```diff
diff --git a/common/flatpak-utils-base.c b/common/flatpak-utils-base.c
index 4cc760a0..88cc5337 100644
--- a/common/flatpak-utils-base.c
+++ b/common/flatpak-utils-base.c
@@ -51,13 +51,14 @@ flatpak_get_timezone (void)
     {
       /* Resolve relative path */
       g_autofree gchar *canonical = flatpak_canonicalize_filename (symlink);
+      g_autofree gchar *real = realpath (canonical, NULL);
       char *canonical_suffix;
       const gchar *tzdir = flatpak_get_tzdir ();
 
       /* Strip the prefix and slashes if possible. */
-      if (g_str_has_prefix (canonical, tzdir))
+      if (g_str_has_prefix (real, tzdir))
         {
-          canonical_suffix = canonical + strlen (tzdir);
+          canonical_suffix = real + strlen (tzdir);
           while (*canonical_suffix == '/')
             canonical_suffix++;
 
```
