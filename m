From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/81] element-web: use openssl 1.1
Date: Fri, 10 Dec 2021 17:06:47 +0000
Message-ID: <150093.patch.d1b2156d4288@nixpkgs.nixlore.dev>
In-Reply-To: <150093@nixpkgs.nixlore.dev>
References: <150093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150093/commits/d1b2156d4288ef9e0df05933426745fcc48bb86f
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1af26dc71297..e743e092191a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3692,6 +3692,7 @@ with pkgs;
   '';
 
   element-web = callPackage ../applications/networking/instant-messengers/element/element-web.nix {
+    inherit (yarn2nix-moretea-openssl_1_1) mkYarnPackage fixup_yarn_lock;
     conf = config.element-web.conf or {};
   };
 
