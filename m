From: "Tomo" <68489118+Tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] poco: add enableApacheSupport option
Date: Wed, 17 May 2023 03:30:29 +0000
Message-ID: <232337.patch.7a71b26c66cb@nixpkgs.nixlore.dev>
In-Reply-To: <232337@nixpkgs.nixlore.dev>
References: <232337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232337/commits/7a71b26c66cbbeb189325eb6a4cae6557072b2fd
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/poco/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/poco/default.nix b/pkgs/development/libraries/poco/default.nix
index 9a9c563fa949..a19d2101d675 100644
--- a/pkgs/development/libraries/poco/default.nix
+++ b/pkgs/development/libraries/poco/default.nix
@@ -10,6 +10,9 @@
 , openssl
 , unixODBC
 , libmysqlclient
+, apr
+  # Opts
+, enableApacheSupport ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +35,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     unixODBC
     libmysqlclient
-  ];
+  ] ++ lib.optional enableApacheSupport [ apr ];
 
   propagatedBuildInputs = [
     zlib
