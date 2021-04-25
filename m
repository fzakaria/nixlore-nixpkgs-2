From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ethminer: mark cuda version as broken
Date: Sun, 25 Apr 2021 11:12:33 +0000
Message-ID: <120588.patch.7787089f1de0@nixpkgs.nixlore.dev>
In-Reply-To: <120588@nixpkgs.nixlore.dev>
References: <120588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120588/commits/7787089f1de027b91837eb6f5c3b917a0dc12b29
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't build on my machine, needs https://github.com/NixOS/nixpkgs/pull/109838
---
 pkgs/tools/misc/ethminer/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/misc/ethminer/default.nix b/pkgs/tools/misc/ethminer/default.nix
index f357a4a9c603..08ec9d8a78d3 100644
--- a/pkgs/tools/misc/ethminer/default.nix
+++ b/pkgs/tools/misc/ethminer/default.nix
@@ -81,5 +81,6 @@ in stdenv.mkDerivation rec {
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ nand0p atemu ];
     license = licenses.gpl2;
+    broken = cudaSupport;
   };
 }
