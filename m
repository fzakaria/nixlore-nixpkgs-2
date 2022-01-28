From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libsForQt5.plasmaMobileGear: 21.08 -> 22.04
Date: Fri, 28 Jan 2022 21:30:10 +0000
Message-ID: <153329.c1024656371@nixpkgs.nixlore.dev>
In-Reply-To: <153329@nixpkgs.nixlore.dev>
References: <153329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153329#issuecomment-1024656371
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building against the last good nixos-unstable c07b471b52be8fbc49a7dc194e9b37a6e19ee04d

Huh, things were working 25 days ago... but now for `plasma5Packages.spacebar`:

```
CMake Error at CMakeLists.txt:37 (find_package):
  By not providing "FindQCoro.cmake" in CMAKE_MODULE_PATH this project has
  asked CMake to find a package configuration file provided by "QCoro", but
  CMake did not find one.

  Could not find a package configuration file provided by "QCoro" with any of
  the following names:

    QCoroConfig.cmake
    qcoro-config.cmake

  Add the installation prefix of "QCoro" to CMAKE_PREFIX_PATH or set
  "QCoro_DIR" to a directory containing one of the above files.  If "QCoro"
  provides a separate development package or SDK, be sure it has been
  installed.
```

* * * 

Reverting 5c09fe1887a09b482aaf2b7213d8c9032b52c81a fixes the build; I must suspect the benign upgrade changed something in the packaging of qcoro.

* * *

Cause of the issues:

 - https://github.com/danvratil/qcoro/commit/8df72d3ac347615980fa5100c6f5a205bbb72b8d

No relevant fix in spacebar yet.

* * *

Not an appropriate fix, but breadcrumbs to fix:

```diff
diff --git a/pkgs/applications/plasma-mobile/spacebar.nix b/pkgs/applications/plasma-mobile/spacebar.nix
index 24e2f6f4715..f1ad3b3b646 100644
--- a/pkgs/applications/plasma-mobile/spacebar.nix
+++ b/pkgs/applications/plasma-mobile/spacebar.nix
@@ -38,6 +38,12 @@ mkDerivation rec {
     qtquickcontrols2
   ];
 
+  # https://github.com/danvratil/qcoro/commit/8df72d3ac347615980fa5100c6f5a205bbb72b8d
+  postPatch = ''
+    sed -i -e 's;QCoro REQUIRED;QCoro5 REQUIRED COMPONENTS Core Network DBus;g' CMakeLists.txt
+    sed -i -e 's;QCoro::QCoro;QCoro5::;g' src/CMakeLists.txt
+  '';
+
   meta = with lib; {
     description = "SMS application for Plasma Mobile";
     homepage = "https://invent.kde.org/plasma-mobile/spacebar";
```
