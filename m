From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mold: mark broken on aarch64
Date: Thu, 01 Jul 2021 14:27:22 +0000
Message-ID: <128889.patch.c64bc214efe7@nixpkgs.nixlore.dev>
In-Reply-To: <128889@nixpkgs.nixlore.dev>
References: <128889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128889/commits/c64bc214efe713c9ec35db28bd9329e6858c2a4e
X-GitHub-Login: nitsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/mold/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/tools/mold/default.nix b/pkgs/development/tools/mold/default.nix
index 3f874a55f599..ee661e622022 100644
--- a/pkgs/development/tools/mold/default.nix
+++ b/pkgs/development/tools/mold/default.nix
@@ -34,5 +34,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/rui314/mold";
     license = lib.licenses.agpl3Plus;
     maintainers = with maintainers; [ nitsky ];
+    broken = stdenv.isAarch64;
   };
 }
