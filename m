From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ps3-disc-dumper: add desktop item
Date: Sat, 12 Dec 2026 19:58:25 +0000
Message-ID: <601509.patch.51e0b377d5ae@nixpkgs.nixlore.dev>
In-Reply-To: <601509@nixpkgs.nixlore.dev>
References: <601509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601509/commits/51e0b377d5ae0a21d2fbe2b61d8475f8c4d3f449
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/ps3-disc-dumper/package.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/by-name/ps/ps3-disc-dumper/package.nix b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
index 63c0474ccbc5..984a4ee2232d 100644
--- a/pkgs/by-name/ps/ps3-disc-dumper/package.nix
+++ b/pkgs/by-name/ps/ps3-disc-dumper/package.nix
@@ -2,12 +2,14 @@
   lib,
   fetchFromGitHub,
   buildDotnetModule,
+  copyDesktopItems,
   dbus,
   dotnetCorePackages,
   libGL,
   libdrm,
   libgbm,
   libxkbcommon,
+  makeDesktopItem,
   nix-update-script,
   wayland,
 }:
@@ -26,10 +28,27 @@ buildDotnetModule (finalAttrs: {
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
