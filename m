From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: 0.5.9.1 -> 0.5.10
Date: Sat, 02 Apr 2022 21:15:24 +0000
Message-ID: <166969.c1086725608@nixpkgs.nixlore.dev>
In-Reply-To: <166969@nixpkgs.nixlore.dev>
References: <166969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166969#issuecomment-1086725608
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/85899#discussion_r414521710
https://github.com/lutris/lutris/blob/d4f77d6b259a75b067bed5ba7c689edc6832a32e/lutris/util/magic.py#L207-L236

please apply
```diff
diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 8fa2f749179..7b9cd94f5d9 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -54,7 +54,6 @@
 let
   # See lutris/util/linux.py
   requiredTools = [
-   file
     xrandr
     pciutils
     psmisc
@@ -123,11 +122,16 @@ buildPythonApplication rec {
     python_magic
   ];

+  postPatch = ''
+    substituteInPlace lutris/util/magic.py \
+      --replace "'libmagic.so.1'" "'${lib.getLib file}/lib/libmagic.so.1'"
+  '';
+
   checkInputs = [ xvfb-run nose flake8 ] ++ requiredTools;
   preCheck = "export HOME=$PWD";
   checkPhase = ''
     runHook preCheck
-   # xvfb-run -s '-screen 0 800x600x24' make test
+    xvfb-run -s '-screen 0 800x600x24' make test
     runHook postCheck
   '';

```
