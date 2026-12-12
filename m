From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ps3-disc-dumper: add desktop item
Date: Sat, 12 Dec 2026 19:58:25 +0000
Message-ID: <601509.patch.3bc9165fbcd6@nixpkgs.nixlore.dev>
In-Reply-To: <601509@nixpkgs.nixlore.dev>
References: <601509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601509/commits/3bc9165fbcd6e908c72080b3e7fd3879a0c1d24b
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3-disc-dumper/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index a2042627cd1f..c84632bc3630 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -2,10 +2,12 @@
   lib,
   fetchFromGitHub,
   buildDotnetModule,
+  copyDesktopItems,
   dbus,
   dotnetCorePackages,
   libGL,
   libxkbcommon,
+  makeDesktopItem,
   nix-update-script,
   wayland,
 }:
@@ -24,10 +26,27 @@ buildDotnetModule (finalAttrs: {
     hash = "sha256-GAqZNecXgvW7N5sdS/PNH7R0qa4ufJUOplu79HLXIpg=";
   };
 
+  nativeBuildInputs = [ copyDesktopItems ];
+
   doCheck = true;
 
+  postInstall = ''
+    install -Dm644 UI.Avalonia/Assets/icon.svg $out/share/icons/hicolor/scalable/apps/ps3-disc-dumper.svg
+  '';
+
   buildType = "Linux";
 
+  desktopItems = [
+    (makeDesktopItem {
+      name = "ps3-disc-dumper";
+      categories = [ "Utility" ];
+      comment = finalAttrs.meta.description;
+      desktopName = "PS3 Disc Dumper";
+      exec = "ps3-disc-dumper";
+      icon = "ps3-disc-dumper";
+    })
+  ];
+
   # needs network
   disabledTests = [
     "Tests.IrdTests.DiscDecryptionKeyTest"
