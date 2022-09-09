From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs/desktops/gnome/extensions/update-extensions.py is broken
Date: Fri, 09 Sep 2022 12:10:06 +0000
Message-ID: <190483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190483
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
For some strange reason there are a lot of duplicates when I try to update. To fix this, I tried to filter them out. But when I do that, it filters out some extensions which are not duplicated so somehow the `pk` is not unique.

```patch
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 9117ea27040..aa9b623cee8 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -245,10 +245,14 @@ def scrape_extensions_index() -> List[Dict[str, Any]]:
             else:
                 raise
 
-    # `pk` is the primary key in the extensions.gnome.org database. Sorting on it will give us a stable,
-    # deterministic ordering.
-    extensions.sort(key=itemgetter("pk"))
-    return extensions
+    # `pk` is the primary key in the extensions.gnome.org database.
+
+    # Remove duplicate entries.
+    used = set()
+    extensions = [extension for extension in extensions if extension["pk"] not in used and (used.add(extension["pk"]) or True)]
+
+    # Sorting on it will give us a stable, deterministic ordering.
+    return sorted(extensions, key=itemgetter("pk"))
 
 
 if __name__ == "__main__":
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. `./pkgs/desktops/gnome/extensions/update-extensions.py`

### Notify maintainers
- @piegamesde
- @jtojnar

---

As side note, `arcmenu@arcmenu.com` version `17` has an invalid zip.

```patch
diff --git a/pkgs/desktops/gnome/extensions/update-extensions.py b/pkgs/desktops/gnome/extensions/update-extensions.py
index 9117ea27040..50641288aff 100755
--- a/pkgs/desktops/gnome/extensions/update-extensions.py
+++ b/pkgs/desktops/gnome/extensions/update-extensions.py
@@ -98,25 +98,29 @@ def generate_extension_versions(
     # Download information once for all extension versions chosen above
     extension_info_cache: Dict[ExtensionVersion, Tuple[str, str]] = {}
     for extension_version in sorted(set(extension_versions.values())):
-        logging.debug(
-            f"[{uuid}] Downloading v{extension_version}"
-        )
-        extension_info_cache[extension_version] = \
-            fetch_extension_data(uuid, str(extension_version))
+        # TODO remove when arcmenu@arcmenu.com version != 17, this version has a broken zip
+        if uuid != "arcmenu@arcmenu.com" and extension_version != "17":
+            logging.debug(
+                f"[{uuid}] Downloading v{extension_version}"
+            )
+            extension_info_cache[extension_version] = fetch_extension_data(uuid, str(extension_version))
 
     # Fill map
     extension_versions_full: Dict[ShellVersion, Dict[str, str]] = {}
     for shell_version, extension_version in extension_versions.items():
-        sha256, metadata = extension_info_cache[extension_version]
-
-        extension_versions_full[shell_version] = {
-            "version": str(extension_version),
-            "sha256": sha256,
-            # The downloads are impure, their metadata.json may change at any time.
-            # Thus, we back it up / pin it to remain deterministic
-            # Upstream issue: https://gitlab.gnome.org/Infrastructure/extensions-web/-/issues/137
-            "metadata": metadata,
-        }
+        # TODO remove when arcmenu@arcmenu.com version != 17, this version has a broken zip
+        if uuid != "arcmenu@arcmenu.com" and extension_version != "17":
+            sha256, metadata = extension_info_cache[extension_version]
+
+            extension_versions_full[shell_version] = {
+                "version": str(extension_version),
+                "sha256": sha256,
+                # The downloads are impure, their metadata.json may change at any time.
+                # Thus, we back it up / pin it to remain deterministic
+                # Upstream issue: https://gitlab.gnome.org/Infrastructure/extensions-web/-/issues/137
+                "metadata": metadata,
+            }
+
     return extension_versions_full
 
 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190483
