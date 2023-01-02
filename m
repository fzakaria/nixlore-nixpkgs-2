From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbluray: Disable compiling of example programs
Date: Mon, 02 Jan 2023 00:27:34 +0000
Message-ID: <208691.patch.1a7f7022061d@nixpkgs.nixlore.dev>
In-Reply-To: <208691@nixpkgs.nixlore.dev>
References: <208691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208691/commits/1a7f7022061d3490d456e9e82531094def242638
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example programs are not needed and it's not necessary to compile them.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/development/libraries/libbluray/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libbluray/default.nix b/pkgs/development/libraries/libbluray/default.nix
index f987e7c6497f..b66c2cd9be77 100644
--- a/pkgs/development/libraries/libbluray/default.nix
+++ b/pkgs/development/libraries/libbluray/default.nix
@@ -50,7 +50,8 @@ stdenv.mkDerivation rec {
     export JDK_HOME="${jdk.home}"
   '';
 
-  configureFlags = lib.optional (!withJava) "--disable-bdjava-jar"
+  configureFlags = [ "--enable-examples=no" ]
+    ++ lib.optional (!withJava) "--disable-bdjava-jar"
     ++ lib.optional (!withMetadata) "--without-libxml2"
     ++ lib.optional (!withFonts) "--without-freetype";
 
