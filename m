From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] libqmi: propagate requireds
Date: Sat, 20 Mar 2021 09:17:29 +0000
Message-ID: <117015.patch.6eed4a89f6fe@nixpkgs.nixlore.dev>
In-Reply-To: <117015@nixpkgs.nixlore.dev>
References: <117015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117015/commits/6eed4a89f6feaa0797418626619562ec287c7ed6
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

glib and libqrtr-glib are listed in the Requires field of the pkg-config file so we need to propagate them in order for depenents to be able to use this library.
---
 pkgs/development/libraries/libqmi/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/libqmi/default.nix b/pkgs/development/libraries/libqmi/default.nix
index 783469157d87..8a3179b03427 100644
--- a/pkgs/development/libraries/libqmi/default.nix
+++ b/pkgs/development/libraries/libqmi/default.nix
@@ -34,9 +34,12 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    glib
     libgudev
     libmbim
+  ];
+
+  propagatedBuildInputs = [
+    glib
     libqrtr-glib
   ];
 
