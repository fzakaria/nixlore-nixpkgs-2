From: "Tom McLaughlin" <tom@codedown.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: trim propagatedBuildOutputs to reduce closure size
Date: Fri, 28 Jan 2022 03:58:41 +0000
Message-ID: <157093.patch.737b911d483b@nixpkgs.nixlore.dev>
In-Reply-To: <157093@nixpkgs.nixlore.dev>
References: <157093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157093/commits/737b911d483b1b0095981a7309e5c0955555b366
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 390227cfe95c..52000ef2c1ec 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -152,6 +152,8 @@ let
       rmdir $out/etc/ssl/{certs,private}
     '';
 
+    propagatedBuildOutputs = [ "out" ];
+
     postFixup = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
       # Check to make sure the main output doesn't depend on perl
       if grep -r '${buildPackages.perl}' $out; then
