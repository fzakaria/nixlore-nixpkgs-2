From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] cryptsetup: remove ? null from inputs, convert to pname+version
Date: Wed, 10 Nov 2021 19:59:47 +0000
Message-ID: <145410.patch.cee0d860fac3@nixpkgs.nixlore.dev>
In-Reply-To: <145410@nixpkgs.nixlore.dev>
References: <145410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145410/commits/cee0d860fac3124bd39b02ebfebde7e6de5e35d1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/filesystems/nixpart/0.4/cryptsetup.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/tools/filesystems/nixpart/0.4/cryptsetup.nix b/pkgs/tools/filesystems/nixpart/0.4/cryptsetup.nix
index 7b2e65d474f7..fa35df7af836 100644
--- a/pkgs/tools/filesystems/nixpart/0.4/cryptsetup.nix
+++ b/pkgs/tools/filesystems/nixpart/0.4/cryptsetup.nix
@@ -8,11 +8,9 @@
 , pkg-config
 , popt
 , enablePython ? true
-, python ? null
+, python
 }:
 
-assert enablePython -> python != null;
-
 stdenv.mkDerivation rec {
   pname = "cryptsetup";
   version = "1.6.3";
