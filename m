From: "Kazutoshi Noguchi" <noguchi.kazutosi+Az0Gjft4@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] softether: add `removeRegionLock` parameter
Date: Thu, 10 Aug 2023 05:25:15 +0000
Message-ID: <248287.patch.aa0574938010@nixpkgs.nixlore.dev>
In-Reply-To: <248287@nixpkgs.nixlore.dev>
References: <248287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248287/commits/aa05749380108d1520ae32400b6867a09f99b281
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/softether/default.nix              |  8 +++++++-
 pkgs/servers/softether/remove-region-lock.patch | 10 ++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/servers/softether/remove-region-lock.patch

diff --git a/pkgs/servers/softether/default.nix b/pkgs/servers/softether/default.nix
index 338933e10bc3..a0742aa39762 100644
--- a/pkgs/servers/softether/default.nix
+++ b/pkgs/servers/softether/default.nix
@@ -1,6 +1,7 @@
 { lib, stdenv, fetchFromGitHub
 , openssl, readline, ncurses, zlib
-, dataDir ? "/var/lib/softether" }:
+, dataDir ? "/var/lib/softether"
+, removeRegionLock ? false }:
 
 stdenv.mkDerivation rec {
   pname = "softether";
@@ -14,6 +15,11 @@ stdenv.mkDerivation rec {
     sha256 = "uSI5IV/Xhu+jnjVUWbYizTcSiOkG7N8IjQPPUSJby+I=";
   };
 
+  patches = lib.optionals removeRegionLock [
+    # https://github.com/SoftEtherVPN/SoftEtherVPN/blob/5f12684b42f747c2d15f3b89a03133c15dd902ea/src/Cedar/Server.c#L10586-L10637
+    ./remove-region-lock.patch
+  ];
+
   buildInputs = [ openssl readline ncurses zlib ];
 
   preConfigure = ''
diff --git a/pkgs/servers/softether/remove-region-lock.patch b/pkgs/servers/softether/remove-region-lock.patch
new file mode 100644
index 000000000000..2f4770c0d663
--- /dev/null
+++ b/pkgs/servers/softether/remove-region-lock.patch
@@ -0,0 +1,10 @@
+--- v4.42-9798/src/Cedar/Server.c	2023-08-08 14:50:00.240140548 +0900
++++ v4.42-9798/src/Cedar/Server.c	2023-08-08 14:50:33.271800128 +0900
+@@ -10905,6 +10905,7 @@
+ // 
+ bool SiIsEnterpriseFunctionsRestrictedOnOpenSource(CEDAR *c)
+ {
++	return false;
+ 	char region[128];
+ 	bool ret = false;
+ 	// Validate arguments
