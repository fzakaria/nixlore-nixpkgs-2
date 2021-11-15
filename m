From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gpodder needs update
Date: Mon, 15 Nov 2021 09:45:44 +0000
Message-ID: <146110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146110
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)
- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: gpodder
current version: 3.10.17
desired version: 3.10.21

###### Notify maintainers
maintainers: @svenkeidel @Mic92

###### Note for maintainers

The youtube download functionality is broken in the currently packaged version, which is fixed in 3.10.21.

Please tag this issue in your PR.

This patch make the new version build and run, but needs work on patches and installCheckPhase:
```diff
diff --git a/pkgs/applications/audio/gpodder/default.nix b/pkgs/applications/audio/gpodder/default.nix
index cd5e476b884..6780860306b 100644
--- a/pkgs/applications/audio/gpodder/default.nix
+++ b/pkgs/applications/audio/gpodder/default.nix
@@ -5,19 +5,19 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "gpodder";
-  version = "3.10.17";
+  version = "3.10.21";
   format = "other";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
     rev = version;
-    sha256 = "0wrk8d4q6ricbcjzlhk10vrk1qg9hi323kgyyd0c8nmh7a82h8pd";
+    sha256 = "sha256-Qb3Hg/MzV+gh48PUzzSObyCIKQizgXyfMEnq60uV41g=";
   };
 
-  patches = [
-    ./disable-autoupdate.patch
-  ];
+  #patches = [
+  #  ./disable-autoupdate.patch
+  #];
 
   postPatch = with lib; ''
     sed -i -re 's,^( *gpodder_dir *= *).*,\1"'"$out"'",' bin/gpodder
@@ -55,6 +55,7 @@ python3Packages.buildPythonApplication rec {
     eyeD3
     podcastparser
     html5lib
+    requests
   ];
 
   makeFlags = [
@@ -68,9 +69,9 @@ python3Packages.buildPythonApplication rec {
     export LC_ALL="en_US.UTF-8"
   '';
 
-  installCheckPhase = ''
-    LC_ALL=C PYTHONPATH=./src:$PYTHONPATH python3 -m gpodder.unittests
-  '';
+  #installCheckPhase = ''
+  #  LC_ALL=C PYTHONPATH=./src:$PYTHONPATH python3 -m gpodder.unittests
+  #'';
 
   meta = with lib; {
     description = "A podcatcher written in python";

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146110
