From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monitoring-plugins: Fix cross compilation
Date: Mon, 28 Feb 2022 11:38:44 +0000
Message-ID: <162201.patch.d2a36b9eeb31@nixpkgs.nixlore.dev>
In-Reply-To: <162201@nixpkgs.nixlore.dev>
References: <162201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162201/commits/d2a36b9eeb316945674650cbe3e844db3e1142d4
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/plugins/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/plugins/default.nix b/pkgs/servers/monitoring/plugins/default.nix
index c7823789081b..6f901e3eda8f 100644
--- a/pkgs/servers/monitoring/plugins/default.nix
+++ b/pkgs/servers/monitoring/plugins/default.nix
@@ -85,6 +85,10 @@ stdenv.mkDerivation rec {
     "--libexecdir=${placeholder "out"}/bin"
     "--with-mailq-command=${mailq}/bin/mailq"
     "--with-sudo-command=/run/wrappers/bin/sudo"
+    # Needed for cross-compilation
+    "--with-ps-command=${procps}/bin/ps"
+    "--with-uptime-command=${procps}/bin/uptime"
+    "PERL=${perl}/bin/perl"
   ];
 
   buildInputs = [
@@ -97,12 +101,16 @@ stdenv.mkDerivation rec {
     openssh
     openssl
     perl
-    procps
     uriparser
     zlib
   ];
 
-  nativeBuildInputs = [ autoreconfHook pkg-config ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    procps # calls ps during configuration
+    libmysqlclient # calls mysql_config during configuration
+  ];
 
   enableParallelBuilding = true;
 
