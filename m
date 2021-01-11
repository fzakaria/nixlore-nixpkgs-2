From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] coturn: apply patch for CVE-2020-26262
Date: Mon, 11 Jan 2021 19:37:21 +0000
Message-ID: <109043.patch.1d919471a974@nixpkgs.nixlore.dev>
In-Reply-To: <109043@nixpkgs.nixlore.dev>
References: <109043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109043/commits/1d919471a9744e329dfa63fe8c06339e73809668
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/coturn/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/servers/coturn/default.nix b/pkgs/servers/coturn/default.nix
index c32ddecc7a36..dba65cafd0c8 100644
--- a/pkgs/servers/coturn/default.nix
+++ b/pkgs/servers/coturn/default.nix
@@ -15,6 +15,11 @@ stdenv.mkDerivation rec {
 
   patches = [
     ./pure-configure.patch
+    (fetchpatch {
+      name = "CVE-2020-26262.patch";
+      url = "https://github.com/coturn/coturn/commit/abfe1fd08d78baa0947d17dac0f7411c3d948e4d.patch";
+      sha256 = "sha256-BuC5IEPWr82W8s9RTGDReYdkL0FAPPsXzDXzfHxya6Q=";
+    })
   ];
 
   meta = with stdenv.lib; {
