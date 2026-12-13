From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cbmc: enable strictDeps and structuredAttrs
Date: Sun, 13 Dec 2026 10:21:06 +0000
Message-ID: <601779.patch.8ec05e0c73dc@nixpkgs.nixlore.dev>
In-Reply-To: <601779@nixpkgs.nixlore.dev>
References: <601779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601779/commits/8ec05e0c73dc0f6f2542ffbda43810146015ae83
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cb/cbmc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/cb/cbmc/package.nix b/pkgs/by-name/cb/cbmc/package.nix
index 84239af90350..4293dadde9d4 100644
--- a/pkgs/by-name/cb/cbmc/package.nix
+++ b/pkgs/by-name/cb/cbmc/package.nix
@@ -38,6 +38,9 @@ stdenv.mkDerivation (finalAttrs: {
       version = "3.0.0";
     }).src;
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     bison
     cmake
