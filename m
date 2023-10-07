From: "Markus S. Wamser" <github-dev@mail2013.wamser.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris-humble-cookies: init
Date: Sat, 07 Oct 2023 16:11:35 +0000
Message-ID: <259599.patch.789c1e825f3e@nixpkgs.nixlore.dev>
In-Reply-To: <259599@nixpkgs.nixlore.dev>
References: <259599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259599/commits/789c1e825f3ef7022eaa30c0b3d54c6be5833209
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/lutris-humble-cookies/default.nix    | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/applications/misc/lutris-humble-cookies/default.nix

diff --git a/pkgs/applications/misc/lutris-humble-cookies/default.nix b/pkgs/applications/misc/lutris-humble-cookies/default.nix
new file mode 100644
index 000000000000..5667ed0f1c63
--- /dev/null
+++ b/pkgs/applications/misc/lutris-humble-cookies/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  stdenvNoCC,
+  python3,
+  fetchFromGitHub,
+}: let
+  runtimePython = python3.withPackages (pythonPackages:
+    with pythonPackages; [
+      click
+    ]);
+in
+  stdenvNoCC.mkDerivation rec {
+    pname = "lutris-humble-cookies";
+    version = "unreleased";
+
+    src = fetchFromGitHub {
+      owner = "rcrit";
+      repo = pname;
+      rev = "cc1dd6c50cc7181370f64848642be9681b87a1d8";
+      hash = "sha256-AsANi5KjohVV+Iv3sN3AlMq3f+hDOWmotY4+Ku+t358=";
+    };
+
+    patchPhase = ''
+      substituteInPlace extract_cookies.py --replace '/usr/bin/python3' '${runtimePython.interpreter}'
+   '';
+
+    doCheck = false;
+
+    installPhase = ''
+      install -Dm755 extract_cookies.py $out/bin/extract_cookies.py
+    '';
+
+    meta = with lib; {
+      mainProgram = "extract_cookies.py";
+      description = "Helper script to transfer Humble Bundle cookie from Firefox to Lutris";
+      homepage = "https://github.com/rcrit/lutris-humble-cookies";
+      license = licenses.gpl3Only;
+      maintainers = with maintainers; [wamserma];
+    };
+  }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 64a2efb5c69f..cd49d2df58e0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33695,6 +33695,8 @@ with pkgs;
     steamSupport = false;
   };
 
+  lutris-humble-cookies = callPackage ../applications/misc/lutris-humble-cookies/default.nix { };
+
   lv2bm = callPackage ../applications/audio/lv2bm { };
 
   lv2lint = callPackage ../applications/audio/lv2lint/default.nix { };
