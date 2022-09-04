From: "Brad Langhorst" <langhorst@neb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isa-l: annotates brokenness on Darwin Aarch64 see #189674
Date: Sun, 04 Sep 2022 23:53:02 +0000
Message-ID: <189780.patch.7afd82c57037@nixpkgs.nixlore.dev>
In-Reply-To: <189780@nixpkgs.nixlore.dev>
References: <189780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189780/commits/7afd82c57037477ebfaaee481d67f2260688bca3
X-GitHub-Login: bwlang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/isa-l/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/isa-l/default.nix b/pkgs/development/libraries/isa-l/default.nix
index 1440065969b2..a8b0afa41d21 100644
--- a/pkgs/development/libraries/isa-l/default.nix
+++ b/pkgs/development/libraries/isa-l/default.nix
@@ -23,5 +23,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/intel/isa-l";
     maintainers = with maintainers; [ jbedo ];
     platforms = platforms.all;
+    broken = stdenv.isDarwin && stdenv.isAarch64; # does not build on M1 mac (asm/hwcap.h file not found) maybe needs gcc not clang?
   };
 }
