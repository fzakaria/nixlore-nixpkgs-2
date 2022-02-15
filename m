From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hplip missing modules.
Date: Tue, 15 Feb 2022 06:35:21 +0000
Message-ID: <114051.c1039909107@nixpkgs.nixlore.dev>
In-Reply-To: <114051@nixpkgs.nixlore.dev>
References: <114051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114051#issuecomment-1039909107
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This diff solves the issue:

```diff
diff --git i/pkgs/development/python-modules/pyqt/5.x.nix w/pkgs/development/python-modules/pyqt/5.x.nix
index f6b84972324..93730fa664d 100644
--- i/pkgs/development/python-modules/pyqt/5.x.nix
+++ w/pkgs/development/python-modules/pyqt/5.x.nix
@@ -88,7 +88,7 @@ in buildPythonPackage rec {
   ];
 
   passthru = {
-    inherit sip;
+    inherit sip pyqt5_sip;
     multimediaEnabled = withMultimedia;
     webKitEnabled = withWebKit;
     WebSocketsEnabled = withWebSockets;
diff --git i/pkgs/misc/drivers/hplip/default.nix w/pkgs/misc/drivers/hplip/default.nix
index adfe889e02d..5bd589b4c77 100644
--- i/pkgs/misc/drivers/hplip/default.nix
+++ w/pkgs/misc/drivers/hplip/default.nix
@@ -79,10 +79,10 @@ python3Packages.buildPythonApplication {
     pygobject3
     reportlab
     usbutils
-    sip_4
     dbus-python
   ] ++ lib.optionals withQt5 [
     pyqt5
+    pyqt5.pyqt5_sip
     enum-compat
   ];
 
```

I will open a PR once https://github.com/NixOS/nixpkgs/pull/160107 is merged, so merge conflicts will be avoided.

@eduardosm since you wrote the `pyqt5_sip` package inside `pyqt5` back in 6347fdf07101e636c4d79bb26f23b064b9d778d3, do you think it'd be proper to move it to `python-packages.nix`?
