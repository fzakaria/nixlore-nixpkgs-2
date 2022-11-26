From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nsis: mark broken on Darwin
Date: Sat, 26 Nov 2022 19:10:28 +0000
Message-ID: <203104.patch.024beb69db24@nixpkgs.nixlore.dev>
In-Reply-To: <203104@nixpkgs.nixlore.dev>
References: <203104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203104/commits/024beb69db24d121d0e30e5501773a31e5b08b4b
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c14f1f71b1da47c660569e4de50c09eba909869c)
---
 pkgs/development/tools/nsis/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/nsis/default.nix b/pkgs/development/tools/nsis/default.nix
index 6e784a2b110b..b9fb3aa711c2 100644
--- a/pkgs/development/tools/nsis/default.nix
+++ b/pkgs/development/tools/nsis/default.nix
@@ -71,5 +71,6 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [ pombeirp ];
     mainProgram = "makensis";
+    broken = stdenv.isDarwin;
   };
 }
