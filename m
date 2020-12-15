From: "Stefan Junker" <mail@stefanjunker.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fixup! fixup! wezterm: add licenses and install other files
Date: Tue, 15 Dec 2020 18:40:16 +0000
Message-ID: <106976.patch.9e3e14ffd1aa@nixpkgs.nixlore.dev>
In-Reply-To: <106976@nixpkgs.nixlore.dev>
References: <106976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106976/commits/9e3e14ffd1aafb199b497a2b80cb157f4315a1ab
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/licenses.nix                                         | 5 -----
 pkgs/applications/terminal-emulators/wezterm/default.nix | 2 +-
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/lib/licenses.nix b/lib/licenses.nix
index 216edd45e665..6e7cd62515c1 100644
--- a/lib/licenses.nix
+++ b/lib/licenses.nix
@@ -55,11 +55,6 @@ lib.mapAttrs (n: v: v // { shortName = n; }) {
     free = false;
   };
 
-  angle = {
-    fullName = "ANGLE";
-    url = "https://github.com/google/angle/blob/master/LICENSE";
-  };
-
   apsl20 = spdx {
     spdxId = "APSL-2.0";
     fullName = "Apple Public Source License 2.0";
diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
index aef4f629a180..5f86c3bcf26f 100644
--- a/pkgs/applications/terminal-emulators/wezterm/default.nix
+++ b/pkgs/applications/terminal-emulators/wezterm/default.nix
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage {
   meta = with lib; {
     description = "A GPU-accelerated cross-platform terminal emulator and multiplexer written by @wez and implemented in Rust";
     homepage = "https://wezfurlong.org/wezterm";
-    license = with licenses; [ angle mit ofl ];
+    license = with licenses; [ bsd3 mit ofl ];
     maintainers = with maintainers; [ steveej ];
     platforms = platforms.unix;
   };
