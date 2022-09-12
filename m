From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evolution-ews: fix missing schemas
Date: Mon, 12 Sep 2022 21:55:32 +0000
Message-ID: <190960.rc968966804@nixpkgs.nixlore.dev>
In-Reply-To: <190960@nixpkgs.nixlore.dev>
References: <190960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190960#discussion_r968966804
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/evolution/evolution-ews/hardcode-gsettings.cocci b/pkgs/applications/networking/mailreaders/evolution/evolution-ews/hardcode-gsettings.cocci
> @@ -0,0 +1,17 @@
> +@@

It would be nice to re-use the patch from e-d-s, since it has more checking. Possibly with something like the following to only whitelist required schemas per each package.

```patch
diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
index a7d4673158b..d7fd7e08e70 100644
--- a/pkgs/desktops/gnome/core/evolution-data-server/default.nix
+++ b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
@@ -147,7 +147,9 @@ stdenv.mkDerivation rec {
           cd "''${sourceRoot:-.}"
           git init
           git add -A
-          spatch --sp-file "${./hardcode-gsettings.cocci}" --dir . --in-place
+          cp ${./hardcode-gsettings.cocci} hardcode-gsettings.cocci
+          cp ${./run.cocci} run.cocci
+          spatch --sp-file "run.cocci" --dir . --in-place
           git diff > "$out"
         '';
 
diff --git a/pkgs/desktops/gnome/core/evolution-data-server/hardcode-gsettings.cocci b/pkgs/desktops/gnome/core/evolution-data-server/hardcode-gsettings.cocci
index 9e60e892b71..1d31f686886 100644
--- a/pkgs/desktops/gnome/core/evolution-data-server/hardcode-gsettings.cocci
+++ b/pkgs/desktops/gnome/core/evolution-data-server/hardcode-gsettings.cocci
@@ -16,15 +16,11 @@ def register_cpp_constant(const_name, val):
 def resolve_cpp_constant(const_name):
     return cpp_constants.get(const_name, const_name)
 
+# These are supposed to be replaced by run.cocci
 e_s_d_schema_constants = [
-    # The following are actually part of e-d-s, despite the name.
-    # We rename the old ambiguos constant name in ./prepare-for-gsettings-patching.patch
-    "\"org.gnome.Evolution.DefaultSources\"",
-    "\"org.gnome.evolution.shell.network-config\"",
 ]
 
 g_d_s_schema_constants = [
-    "\"org.gnome.system.proxy\"",
 ]
 
 def get_schema_directory(schema_path):
diff --git a/pkgs/desktops/gnome/core/evolution-data-server/run.cocci b/pkgs/desktops/gnome/core/evolution-data-server/run.cocci
new file mode 100644
index 00000000000..e8cb3abbfab
--- /dev/null
+++ b/pkgs/desktops/gnome/core/evolution-data-server/run.cocci
@@ -0,0 +1,14 @@
+#include "hardcode-gsettings.cocci"
+
+@initialize:python@
+@@
+e_s_d_schema_constants = [
+    # The following are actually part of e-d-s, despite the name.
+    # We rename the old ambiguos constant name in ./prepare-for-gsettings-patching.patch
+    "\"org.gnome.Evolution.DefaultSources\"",
+    "\"org.gnome.evolution.shell.network-config\"",
+]
+
+g_d_s_schema_constants = [
+    "\"org.gnome.system.proxy\"",
+]
```

Ideally we would move the `"\"org.gnome.evolution-data-server` prefix there but not sure about the cleanest way. Maybe having the `run.cocci` set a `schema_constants: List[Tuple[str, function]]` variable and the `hardcode-gsettings.patch` would just iterate over it.
