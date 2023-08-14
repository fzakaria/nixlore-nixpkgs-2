From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtk2,gtk3: rename derivation name
Date: Mon, 14 Aug 2023 06:33:29 +0000
Message-ID: <246248.c1676755774@nixpkgs.nixlore.dev>
In-Reply-To: <246248@nixpkgs.nixlore.dev>
References: <246248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246248#issuecomment-1676755774
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/libraries/glib/default.nix b/pkgs/development/libraries/glib/default.nix
index 8a1ba46f50eb..79d0e4d0cde2 100644
--- a/pkgs/development/libraries/glib/default.nix
+++ b/pkgs/development/libraries/glib/default.nix
@@ -249,8 +249,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     makeSchemaDataDirPath = dir: name: "${dir}/share/gsettings-schemas/${name}";
     makeSchemaPath = dir: name: "${makeSchemaDataDirPath dir name}/glib-2.0/schemas";
-    getSchemaPath = pkg: makeSchemaPath pkg pkg.name;
-    getSchemaDataDirPath = pkg: makeSchemaDataDirPath pkg pkg.name;
+    getSchemaPath = pkg: makeSchemaPath pkg (pkg.schemaDirName or pkg.name);
+    getSchemaDataDirPath = pkg: makeSchemaDataDirPath pkg (pkg.schemaDirName or pkg.name);
 
     tests = {
       withChecks = finalAttrs.finalPackage.overrideAttrs (_: { doCheck = true; });
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index a527faf5a8be..6c0da799815c 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -228,6 +228,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    schemaDirName = "gtk+3-${finalAttrs.version}";
     updateScript = gnome.updateScript {
       packageName = "gtk+";
       attrPath = "gtk3";
```

this would be a fix but `gtk3.name` in `--prefix XDG_DATA_DIRS : "${gtk3}/share/gsettings-schemas/${gtk3.name}/"` still remains broken and it's used out of tree a lot
