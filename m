From: "Mats" <mats@mats.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ipmitool: package the iana enterprise numbers
Date: Wed, 07 Dec 2022 18:21:18 +0000
Message-ID: <205024.patch.83552004b1a0@nixpkgs.nixlore.dev>
In-Reply-To: <205024@nixpkgs.nixlore.dev>
References: <205024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205024/commits/83552004b1a04cd23fbc598470716878fe30be40
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/system/ipmitool/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/ipmitool/default.nix b/pkgs/tools/system/ipmitool/default.nix
index 9293951d7468..74beac8a71de 100644
--- a/pkgs/tools/system/ipmitool/default.nix
+++ b/pkgs/tools/system/ipmitool/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, autoreconfHook, openssl, readline }:
+{ stdenv, lib, fetchFromGitHub, fetchurl, autoreconfHook, openssl, readline }:
 
 stdenv.mkDerivation rec {
   pname = "ipmitool";
@@ -11,6 +11,13 @@ stdenv.mkDerivation rec {
     hash = "sha256-VVYvuldRIHhaIUibed9cLX8Avfy760fdBLNO8MoUKCk=";
   };
 
+  # IANA list of enterprise numbers
+  # Public domain, see: https://www.iana.org/help/licensing-terms
+  enterprise_numbers = fetchurl {
+    url = "https://www.iana.org/assignments/enterprise-numbers.txt";
+    hash = "sha256-aA7FPF3kLDDzeq7lc3n1dnLBaPKY6sdZXf5B7A6/ArI=";
+  };
+
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = [ openssl readline ];
 
@@ -19,6 +26,11 @@ stdenv.mkDerivation rec {
       --replace 'AC_MSG_WARN([** Neither wget nor curl could be found.])' 'AM_CONDITIONAL([DOWNLOAD], [false])'
   '';
 
+  # Install the IANA enterprise numbers
+  postInstall = ''
+    install -D ${enterprise_numbers} $out/share/misc/enterprise-numbers
+  '';
+
   meta = with lib; {
     description = "Command-line interface to IPMI-enabled devices";
     license = licenses.bsd3;
