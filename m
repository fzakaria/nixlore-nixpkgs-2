From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] river-tag-overlay: unmark broken on aarch64
Date: Mon, 24 Apr 2023 20:30:58 +0000
Message-ID: <228015.patch.f70cb60ec815@nixpkgs.nixlore.dev>
In-Reply-To: <228015@nixpkgs.nixlore.dev>
References: <228015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228015/commits/f70cb60ec815439c1a62c0db9dd318b5d17c8a18
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package didn't build on aarch64 when it was added, but now it
does.  In the meantime we bumped the default GCC on aarch64, so
presumably that fixed it.
---
 pkgs/applications/misc/river-tag-overlay/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/river-tag-overlay/default.nix b/pkgs/applications/misc/river-tag-overlay/default.nix
index 0cec751a199c..902f6e816148 100644
--- a/pkgs/applications/misc/river-tag-overlay/default.nix
+++ b/pkgs/applications/misc/river-tag-overlay/default.nix
@@ -35,6 +35,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3Only;
     maintainers = with maintainers; [ edrex ];
     platforms = platforms.linux;
-    broken = stdenv.isAarch64;
   };
 }
