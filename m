From: "Bob van der Linden" <bobvanderlinden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] asusctl: patchup /usr/ references
Date: Sat, 20 Nov 2021 12:02:35 +0000
Message-ID: <146751.patch.fe66bef6f92b@nixpkgs.nixlore.dev>
In-Reply-To: <146751@nixpkgs.nixlore.dev>
References: <146751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146751/commits/fe66bef6f92b57aca63b9e48ebe108fd7e48e46e
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/asusctl/default.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/asusctl/default.nix b/pkgs/os-specific/linux/asusctl/default.nix
index 4330b7735a5f..6ae501bd4779 100644
--- a/pkgs/os-specific/linux/asusctl/default.nix
+++ b/pkgs/os-specific/linux/asusctl/default.nix
@@ -1,6 +1,6 @@
 { lib, fetchFromGitLab, rustPlatform
 , pkg-config
-, udev
+, udev, e2fsprogs
 }:
 
 with rustPlatform;
@@ -16,6 +16,19 @@ buildRustPackage rec {
     hash = "sha256-s0y5oK079Mwg9RTbSbcW1jGjhRH0X/GnSPI1e/G8m1c=";
   };
 
+  prePatch = ''
+    for file in \
+      daemon-user/src/user_config.rs \
+      daemon/src/ctrl_anime/config.rs
+    do
+      substituteInPlace $file \
+        --replace /usr/share/ $out/share/
+    done
+
+    substituteInPlace daemon/src/ctrl_rog_bios.rs \
+      --replace /usr/bin/chattr ${e2fsprogs}/bin/chattr
+  '';
+
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [ udev ];
 
