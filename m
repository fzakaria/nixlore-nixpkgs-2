From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meld: 3.21.2 -> 3.22.0
Date: Sun, 11 Sep 2022 14:31:49 +0000
Message-ID: <190598.rc967838278@nixpkgs.nixlore.dev>
In-Reply-To: <190598.rc967571674@nixpkgs.nixlore.dev>
References: <190598@nixpkgs.nixlore.dev> <190598.rc967571674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190598#discussion_r967838278
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/meld/fix-path.patch b/pkgs/applications/version-management/meld/fix-path.patch
> @@ -0,0 +1,12 @@
> [...]
> +--- a/bin/meson.build
> ++++ b/bin/meson.build
> +@@ -2,6 +2,6 @@
> + configure_file(
> +     input: 'meld',
> +     output: 'meld',
> +-    command: ['../meson_shebang_normalisation.py', '@INPUT@', '@OUTPUT@'],
> ++    command: [python3, join_paths(meson.current_source_dir(), '../meson_shebang_normalisation.py'), '@INPUT@', '@OUTPUT@'],

Looks like the issue is actually [fixed now](https://gitlab.gnome.org/GNOME/meld/-/commit/4846b2c8e6a2602301ebd79e511f71e06d233fc5#note_1532485) so no need to match that. Just make sure to update the website. And maybe use `patchShebangs` instead of patching the build scripts:

```patch
diff --git a/pkgs/applications/version-management/meld/default.nix b/pkgs/applications/version-management/meld/default.nix
index 9c84b7bae14..121a0cdf773 100644
--- a/pkgs/applications/version-management/meld/default.nix
+++ b/pkgs/applications/version-management/meld/default.nix
@@ -27,8 +27,6 @@ python3.pkgs.buildPythonApplication rec {
     sha256 = "sha256-P8EHyY7251NY/9Kw0UyF3bSP4UoR6TmpQyL6qo6QxA0=";
   };
 
-  patches = [./fix-path.patch];
-
   nativeBuildInputs = [
     meson
     ninja
@@ -58,6 +56,10 @@ python3.pkgs.buildPythonApplication rec {
   # https://github.com/NixOS/nixpkgs/issues/56943
   strictDeps = false;
 
+  postPatch = ''
+    patchShebangs meson_shebang_normalisation.py
+  '';
+
   passthru = {
     updateScript = gnome.updateScript {
       packageName = pname;
@@ -67,7 +69,7 @@ python3.pkgs.buildPythonApplication rec {
 
   meta = with lib; {
     description = "Visual diff and merge tool";
-    homepage = "http://meldmerge.org/";
+    homepage = "https://meld.app/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux ++ platforms.darwin;
     maintainers = with maintainers; [ jtojnar mimame ];
```
