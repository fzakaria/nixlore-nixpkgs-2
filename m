From: "Armeen Mahdian" <mahdianarmeen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _389-ds-base: 2.0.7 -> 2.1.1
Date: Tue, 26 Apr 2022 20:13:58 +0000
Message-ID: <170480.patch.5e622a2fd677@nixpkgs.nixlore.dev>
In-Reply-To: <170480@nixpkgs.nixlore.dev>
References: <170480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170480/commits/5e622a2fd677b992ef5583143fa2340d2ec0e431
X-GitHub-Login: armeenm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ldap/389/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/ldap/389/default.nix b/pkgs/servers/ldap/389/default.nix
index aa46426142bd..37058b6a7244 100644
--- a/pkgs/servers/ldap/389/default.nix
+++ b/pkgs/servers/ldap/389/default.nix
@@ -13,6 +13,7 @@
 , libevent
 , libkrb5
 , lm_sensors
+, lmdb
 , net-snmp
 , nspr
 , nss
@@ -43,13 +44,13 @@
 
 stdenv.mkDerivation rec {
   pname = "389-ds-base";
-  version = "2.0.7";
+  version = "2.1.1";
 
   src = fetchFromGitHub {
     owner = "389ds";
     repo = pname;
     rev = "${pname}-${version}";
-    sha256 = "sha256-aM1qo+yHrCFespPWHv2f25ooqQVCIZGaZS43dY6kiC4=";
+    hash = "sha256-ncSViN3RLzVoMDJ1yM3RCQ73G/G23GCJCal6QuAeBlY=";
   };
 
   nativeBuildInputs = [ autoreconfHook pkg-config doxygen ];
@@ -63,6 +64,7 @@ stdenv.mkDerivation rec {
     libevent
     libkrb5
     lm_sensors
+    lmdb
     net-snmp
     nspr
     nss
