From: "Alex James" <git@alextjam.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smartmontools: always set scriptpath
Date: Thu, 04 Aug 2022 05:16:47 +0000
Message-ID: <185094.patch.ebccf7902f4a@nixpkgs.nixlore.dev>
In-Reply-To: <185094@nixpkgs.nixlore.dev>
References: <185094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185094/commits/ebccf7902f4aff7a3a7953f24380903150caea9e
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

configure.ac in smartmontools defines a PATH override for scripts to
use. This defaults to /usr/local/bin:/usr/bin:/bin if no path is
specified using --with-scriptpath. --with-scriptpath=no disables the
PATH override.

configureFlags doesn't include --with-scriptpath if enableMail is set to
false. This causes smartd_notify.sh to break when it tries to execute
sed.

Fix this by specifying --with-scriptpath=no when enableMail is false.
---
 pkgs/tools/system/smartmontools/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/system/smartmontools/default.nix b/pkgs/tools/system/smartmontools/default.nix
index 18dc89a86804..de908386153f 100644
--- a/pkgs/tools/system/smartmontools/default.nix
+++ b/pkgs/tools/system/smartmontools/default.nix
@@ -36,7 +36,16 @@ stdenv.mkDerivation rec {
     cp -v ${driverdb} drivedb.h
   '';
 
-  configureFlags = lib.optional enableMail "--with-scriptpath=${lib.makeBinPath [ inetutils mailutils ]}";
+  configureFlags =
+    let
+      scriptPath =
+        if enableMail then
+          "${lib.makeBinPath [ inetutils mailutils ]}"
+        else
+          "no";
+    in [
+      "--with-scriptpath=${scriptPath}"
+    ];
 
   nativeBuildInputs = [ autoreconfHook ];
   buildInputs = lib.optionals stdenv.isDarwin [ IOKit ApplicationServices ];
