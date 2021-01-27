From: "Michael Weiss" <dev.primeos@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,google-chrome: Mark as insecure
Date: Wed, 27 Jan 2021 19:05:32 +0000
Message-ID: <110953.patch.cf4247739468@nixpkgs.nixlore.dev>
In-Reply-To: <110953@nixpkgs.nixlore.dev>
References: <110953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110953/commits/cf424773946811740a96d78248a85226dbd7422b
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since web browsers are especially security critical we should mark them
as insecure so that users are aware of the risks.
---
 nixos/release-combined.nix                             |  1 -
 .../networking/browsers/chromium/browser.nix           | 10 ++++++++++
 .../networking/browsers/google-chrome/default.nix      | 10 ++++++++++
 3 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index a529a0251f2c..d1e9d849f146 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -62,7 +62,6 @@ in rec {
         (onFullSupported "nixos.tests.boot-stage1")
         (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiCdrom")
         (onSystems ["x86_64-linux"] "nixos.tests.boot.uefiUsb")
-        (onSystems ["x86_64-linux"] "nixos.tests.chromium")
         (onFullSupported "nixos.tests.containers-imperative")
         (onFullSupported "nixos.tests.containers-ip")
         (onSystems ["x86_64-linux"] "nixos.tests.docker")
diff --git a/pkgs/applications/networking/browsers/chromium/browser.nix b/pkgs/applications/networking/browsers/chromium/browser.nix
index 4b02169f187b..e9a932cfbcbc 100644
--- a/pkgs/applications/networking/browsers/chromium/browser.nix
+++ b/pkgs/applications/networking/browsers/chromium/browser.nix
@@ -91,5 +91,15 @@ mkChromiumDerivation (base: rec {
     hydraPlatforms = if channel == "stable" then ["aarch64-linux" "x86_64-linux"] else [];
     timeout = 172800; # 48 hours
     broken = channel == "dev"; # Requires LLVM 11
+    knownVulnerabilities = [
+      ''
+        This version of Chromium is outdated, has known security issues,
+        and will no longer be updated. Please consider switching to the new
+        stable NixOS channel (20.09) or installing Chromium from an active
+        channel. A list of the missing security fixes can be found here:
+        https://chromereleases.googleblog.com/2021/01/stable-channel-update-for-desktop.html
+        https://chromereleases.googleblog.com/2021/01/stable-channel-update-for-desktop_19.html
+      ''
+    ];
   };
 })
diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index d3b2b516f6a8..d684f86415d7 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -152,5 +152,15 @@ in stdenv.mkDerivation {
     license = licenses.unfree;
     maintainers = [ maintainers.msteen ];
     platforms = [ "x86_64-linux" ];
+    knownVulnerabilities = [
+      ''
+        This version of Google Chrome is outdated, has known security issues,
+        and will no longer be updated. Please consider switching to the new
+        stable NixOS channel (20.09) or installing Google Chrome from an active
+        channel. A list of the missing security fixes can be found here:
+        https://chromereleases.googleblog.com/2021/01/stable-channel-update-for-desktop.html
+        https://chromereleases.googleblog.com/2021/01/stable-channel-update-for-desktop_19.html
+      ''
+    ];
   };
 }
