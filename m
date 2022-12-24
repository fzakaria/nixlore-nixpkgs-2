From: "John" <51028009+john-rodewald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prusa-slicer: fix binary name on Darwin
Date: Sat, 24 Dec 2022 13:39:17 +0000
Message-ID: <207568.patch.1dbcda5a246c@nixpkgs.nixlore.dev>
In-Reply-To: <207568@nixpkgs.nixlore.dev>
References: <207568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207568/commits/1dbcda5a246c93e0d5b17d39aa25021815200ba7
X-GitHub-Login: john-rodewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/prusa-slicer/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/misc/prusa-slicer/default.nix b/pkgs/applications/misc/prusa-slicer/default.nix
index 9c996e321152..697d1a096e1a 100644
--- a/pkgs/applications/misc/prusa-slicer/default.nix
+++ b/pkgs/applications/misc/prusa-slicer/default.nix
@@ -183,5 +183,7 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/prusa3d/PrusaSlicer";
     license = licenses.agpl3;
     maintainers = with maintainers; [ moredread tweber ];
+  } // lib.optionalAttrs (stdenv.isDarwin) {
+    mainProgram = "PrusaSlicer";
   };
 }
