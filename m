From: =?utf-8?q?Mustafa_=C3=87al=C4=B1=C5=9Fkan?= <musfay@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcre: enable utf-8
Date: Fri, 11 Jun 2021 20:50:54 +0000
Message-ID: <126627.patch.ed4769d3f461@nixpkgs.nixlore.dev>
In-Reply-To: <126627@nixpkgs.nixlore.dev>
References: <126627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126627/commits/ed4769d3f461d5eea470f3c9c6d824e4cec24602
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/pcre/default.nix b/pkgs/development/libraries/pcre/default.nix
index c91d4e2bd0c2..4a29034cd191 100644
--- a/pkgs/development/libraries/pcre/default.nix
+++ b/pkgs/development/libraries/pcre/default.nix
@@ -27,6 +27,7 @@ in stdenv.mkDerivation {
   configureFlags = optional (!stdenv.hostPlatform.isRiscV && !(stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64)) "--enable-jit" ++ [
     "--enable-unicode-properties"
     "--disable-cpp"
+    "--enable-utf8"
   ]
     ++ optional (variant != null) "--enable-${variant}";
 
