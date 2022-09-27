From: =?utf-8?q?Amedeo_Moln=C3=A1r?= <amedeo.molnar@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix aarch32 check
Date: Tue, 27 Sep 2022 10:55:13 +0000
Message-ID: <193164.patch.494f9569c9ed@nixpkgs.nixlore.dev>
In-Reply-To: <193164@nixpkgs.nixlore.dev>
References: <193164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193164/commits/494f9569c9ed14639bf7d7da2b72332d15f87690
X-GitHub-Login: nek0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/all-hardware.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/profiles/all-hardware.nix b/nixos/modules/profiles/all-hardware.nix
index 5fa64a6c52e9..4d7ae2867db3 100644
--- a/nixos/modules/profiles/all-hardware.nix
+++ b/nixos/modules/profiles/all-hardware.nix
@@ -57,7 +57,7 @@ in
 
       # Hyper-V support.
       "hv_storvsc"
-    ] ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch [
+    ] ++ lib.optionals pkgs.stdenv.hostPlatform.isAarch32 [
       # Most of the following falls into two categories:
       #  - early KMS / early display
       #  - early storage (e.g. USB) support
