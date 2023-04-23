From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tofi: unmark broken on aarch64
Date: Sun, 23 Apr 2023 11:20:31 +0000
Message-ID: <227784.patch.a3a37e7987b8@nixpkgs.nixlore.dev>
In-Reply-To: <227784@nixpkgs.nixlore.dev>
References: <227784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227784/commits/a3a37e7987b83f1841be11a9cf8136254eb064f9
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the tofi package was added, it didn't build on aarch64, but now
it does, presumably due to the GCC upgrade.
---
 pkgs/applications/misc/tofi/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/misc/tofi/default.nix b/pkgs/applications/misc/tofi/default.nix
index 9438201d45a8..3ea63a90390c 100644
--- a/pkgs/applications/misc/tofi/default.nix
+++ b/pkgs/applications/misc/tofi/default.nix
@@ -34,6 +34,5 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fbergroth ];
     platforms = platforms.linux;
-    broken = stdenv.isAarch64;
   };
 }
