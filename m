From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/41] add IS_RELEASE=1 to minimize symlinking
Date: Mon, 20 Jun 2022 12:25:52 +0000
Message-ID: <178320.patch.a7ad79e96a6b@nixpkgs.nixlore.dev>
In-Reply-To: <178320@nixpkgs.nixlore.dev>
References: <178320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178320/commits/a7ad79e96a6b0ccc09898651fab8b7fdb91bd28d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/koreader/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/misc/koreader/default.nix b/pkgs/applications/misc/koreader/default.nix
index 7c24e8158287..74626dc7d244 100644
--- a/pkgs/applications/misc/koreader/default.nix
+++ b/pkgs/applications/misc/koreader/default.nix
@@ -190,6 +190,7 @@ in stdenv.mkDerivation {
 
   makeFlags = [
     "PARALLEL_JOBS=$NIX_BUILD_CORES"
+    "IS_RELEASE=1"
   ];
 
   # koreader does not have a separate `make install` target
