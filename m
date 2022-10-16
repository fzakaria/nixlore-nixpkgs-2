From: "Tobias Bergkvist" <tobias@bergkv.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qemu: Put `--enable-dbus-display` and `--enable-modules` on same line
Date: Sun, 16 Oct 2022 19:36:27 +0000
Message-ID: <196314.patch.0f4950f38c41@nixpkgs.nixlore.dev>
In-Reply-To: <196314@nixpkgs.nixlore.dev>
References: <196314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196314/commits/0f4950f38c41114df98119bb540f2867cac31d1e
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/virtualization/qemu/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
index 9a39d34ed43e..0e1b062358dd 100644
--- a/pkgs/applications/virtualization/qemu/default.nix
+++ b/pkgs/applications/virtualization/qemu/default.nix
@@ -167,8 +167,7 @@ stdenv.mkDerivation rec {
     ++ lib.optional smbdSupport "--smbd=${samba}/bin/smbd"
     ++ lib.optional uringSupport "--enable-linux-io-uring"
     ++ lib.optional canokeySupport "--enable-canokey"
-    ++ lib.optional dbusDisplaySupport "--enable-dbus-display"
-    ++ lib.optional dbusDisplaySupport "--enable-modules";
+    ++ lib.optionals dbusDisplaySupport [ "--enable-dbus-display" "--enable-modules" ];
 
   dontWrapGApps = true;
 
