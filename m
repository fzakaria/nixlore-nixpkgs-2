From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bumblebee: mark broken
Date: Wed, 03 Aug 2022 19:35:24 +0000
Message-ID: <185045.patch.4d422b322635@nixpkgs.nixlore.dev>
In-Reply-To: <185045@nixpkgs.nixlore.dev>
References: <185045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185045/commits/4d422b322635d67a0a42592b0c4ac55333d66412
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* refactor
---
 pkgs/tools/X11/bumblebee/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/X11/bumblebee/default.nix b/pkgs/tools/X11/bumblebee/default.nix
index 534099ea5ac4..914972d91aa7 100644
--- a/pkgs/tools/X11/bumblebee/default.nix
+++ b/pkgs/tools/X11/bumblebee/default.nix
@@ -132,10 +132,13 @@ in stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
-    homepage = "https://github.com/Bumblebee-Project/Bumblebee";
     description = "Daemon for managing Optimus videocards (power-on/off, spawns xservers)";
-    platforms = platforms.linux;
+    homepage = "https://github.com/Bumblebee-Project/Bumblebee";
     license = licenses.gpl3;
     maintainers = with maintainers; [ abbradar ];
+    platforms = platforms.linux;
+    # linking fails with multiple error of type:
+    # multiple definition of `bb_pm_method_string'; src/module.o:(.bss+0x0): first defined here
+    broken = true; # Added 03-08-2022
   };
 }
