From: "Reed" <mrnitsuj1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cinny-desktop: use openssl_1_1
Date: Sat, 17 Sep 2022 13:29:53 +0000
Message-ID: <191659.patch.3913119f037d@nixpkgs.nixlore.dev>
In-Reply-To: <191659@nixpkgs.nixlore.dev>
References: <191659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191659/commits/3913119f037da15ad7ba4514a2dfb1e900ac2b91
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a54ee9c4c6df..de73b2ac9b82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3297,7 +3297,9 @@ with pkgs;
 
   cinny = callPackage ../applications/networking/instant-messengers/cinny { stdenv = stdenvNoCC; };
 
-  cinny-desktop = callPackage ../applications/networking/instant-messengers/cinny-desktop { };
+  cinny-desktop = callPackage ../applications/networking/instant-messengers/cinny-desktop {
+    openssl = openssl_1_1;
+  };
 
   ckbcomp = callPackage ../tools/X11/ckbcomp { };
 
