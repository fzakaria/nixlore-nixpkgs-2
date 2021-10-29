From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ucg: mark as broken for ARM64
Date: Fri, 29 Oct 2021 17:56:56 +0000
Message-ID: <143708.patch.f87e45d17e86@nixpkgs.nixlore.dev>
In-Reply-To: <143708@nixpkgs.nixlore.dev>
References: <143708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143708/commits/f87e45d17e866f522a51b37dcb98f6415243a1aa
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/ucg/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/text/ucg/default.nix b/pkgs/tools/text/ucg/default.nix
index d81b5a14f091..26ad59fbb8e6 100644
--- a/pkgs/tools/text/ucg/default.nix
+++ b/pkgs/tools/text/ucg/default.nix
@@ -34,7 +34,9 @@ in stdenv.mkDerivation {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ AndersonTorres ];
     platforms = with platforms; unix;
+    broken = stdenv.isAarch64; # cpuid.h: no such file or directory
   };
 
   passthru.tests = { inherit (nixosTests) ucg; };
 }
+# TODO: report upstream
