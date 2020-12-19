From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: deluge: enable tests
Date: Sat, 19 Dec 2020 15:48:37 +0000
Message-ID: <107201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107201
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a todo item for me or anyone else willing to take up the task than a bug report.

The deluge (2.x) package was originally packaged without tests, because a required package, pytest-twisted, was not packaged at the time. It is packaged now, but enabling tests reveals a lot of failures.

```
diff --git a/pkgs/applications/networking/p2p/deluge/2/default.nix b/pkgs/applications/networking/p2p/deluge/2/default.nix
index 2e9f08ce98a..12fc800ddc6 100644
--- a/pkgs/applications/networking/p2p/deluge/2/default.nix
+++ b/pkgs/applications/networking/p2p/deluge/2/default.nix
@@ -21,11 +21,13 @@ pythonPackages.buildPythonPackage rec {
   nativeBuildInputs = [ intltool wrapGAppsHook glib ];
 
   checkInputs = with pythonPackages; [
-    pytest /* pytest-twisted */ pytestcov mock
+    pytest pytest-twisted pytestcov mock
     mccabe pylint
   ];
 
-  doCheck = false; # until pytest-twisted is packaged
+  preCheck = ''
+    export HOME=$(mktemp -d)
+  '';
 
   postInstall = ''
      mkdir -p $out/share/applications
```

Most warnings are caused by the update to Python 3.8, and can be fixed by updating deluge to the latest commit ifrom the develop branch. We should consider cherry-picking some of the fixes from there, since a lot of warnings are spammed in the log in a normal setup as well.

However 55 failed tests remain.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/107201
