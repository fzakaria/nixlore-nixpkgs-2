From: "Zane van Iperen" <zane@zanevaniperen.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wineserverHook: init
Date: Mon, 28 Aug 2023 17:48:51 +0000
Message-ID: <252014.patch.7709aabc2934@nixpkgs.nixlore.dev>
In-Reply-To: <252014@nixpkgs.nixlore.dev>
References: <252014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252014/commits/7709aabc2934964d9bd942834bbd5d499159a17b
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Spawns a wineserver instance for the lifetime of the build. Allows using
wine during the build process.
---
 .../setup-hooks/wineserver-hook/default.nix   | 32 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/wineserver-hook/default.nix

diff --git a/pkgs/build-support/setup-hooks/wineserver-hook/default.nix b/pkgs/build-support/setup-hooks/wineserver-hook/default.nix
new file mode 100644
index 0000000000000..277748a536a96
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/wineserver-hook/default.nix
@@ -0,0 +1,32 @@
+{ lib
+, makeSetupHook
+, writeScript
+, wine
+}:
+let
+  wineExecutable = lib.getExe wine;
+in
+makeSetupHook {
+  name = "wineserver-hook";
+
+  propagatedBuildInputs = [
+    wine
+  ];
+
+  passthru = {
+    inherit wine wineExecutable;
+  };
+
+} (writeScript "wineserver-hook" ''
+  export WINEDEBUG=fixme-all,err-systray
+  export WINEPREFIX=/tmp/wine
+  export WINEDLLOVERRIDES="winemenubuilder.exe=d"
+
+  mkdir -p "$WINEPREFIX"
+  ${wine}/bin/wineserver -p >/dev/null
+  ${wine}/bin/wineboot -i >/dev/null
+
+  ${wineExecutable} reg add 'HKCU\Software\Wine\Drivers' /f /v Graphics /d "null" >/dev/null
+  ${wineExecutable} reg add 'HKCU\Software\Wine\Drivers' /f /v Audio /d "" >/dev/null
+  ${wineExecutable} reg add 'HKCU\Software\Wine\WineDbg' /f /v ShowCrashDialog /t REG_DWORD /d 0 >/dev/null
+'')
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 77f0edd415421..33c3a4dfa15f9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41512,6 +41512,10 @@ with pkgs;
     wineRelease = "wayland";
   });
 
+  wineserverHook = callPackage ../build-support/setup-hooks/wineserver-hook {
+    wine = wineWowPackages.minimal;
+  };
+
   wineasio = callPackage ../applications/emulators/wineasio { };
 
   wishbone-tool = callPackage ../development/tools/misc/wishbone-tool { };
