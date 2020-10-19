From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] use fetchzip
Date: Mon, 19 Oct 2020 09:39:17 +0000
Message-ID: <101057.patch.99176c09555c@nixpkgs.nixlore.dev>
In-Reply-To: <101057@nixpkgs.nixlore.dev>
References: <101057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101057/commits/99176c09555cf94c66184c0953e9e85b9317feba
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/relibc/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/relibc/default.nix b/pkgs/development/libraries/relibc/default.nix
index 0d419a0207a8..f4c9e1e7117a 100644
--- a/pkgs/development/libraries/relibc/default.nix
+++ b/pkgs/development/libraries/relibc/default.nix
@@ -8,7 +8,7 @@ let
   bootstrapCrossRust = stdenvNoCC.mkDerivation {
     name = "binary-redox-rust";
 
-    src = fetchTarball {
+    src = buildPackages.fetchzip {
       name = "redox-rust-toolchain.tar.gz";
       url = "https://www.dropbox.com/s/qt7as0j7cwnin8z/redox-rust-toolchain.tar.gz?dl=1";
       sha256 = "1g17qp2q6b88p04yclkw6amm374pqlakrmw9kd86vw8z4g70jkxm";
