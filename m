From: "Michael Eden" <themichaeleden@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] erlang: cross compile support
Date: Sat, 17 Oct 2020 15:15:22 +0000
Message-ID: <100835.patch.0b0dc384b52b@nixpkgs.nixlore.dev>
In-Reply-To: <100835@nixpkgs.nixlore.dev>
References: <100835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100835/commits/0b0dc384b52b1247428af591241ae07f662edd33
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/erlang/generic-builder.nix       | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/erlang/generic-builder.nix b/pkgs/development/interpreters/erlang/generic-builder.nix
index 18b658ae37ce..bcc2436cbbc8 100644
--- a/pkgs/development/interpreters/erlang/generic-builder.nix
+++ b/pkgs/development/interpreters/erlang/generic-builder.nix
@@ -6,6 +6,7 @@
 , libGL ? null, libGLU ? null, wxGTK ? null, wxmac ? null, xorg ? null # wxSupport
 , parallelBuild ? false
 , withSystemd ? stdenv.isLinux, systemd # systemd support in epmd
+, buildPackages
 }:
 
 { baseName ? "erlang"
@@ -43,6 +44,8 @@ let
   inherit (stdenv.lib) optional optionals optionalAttrs optionalString;
   wxPackages2 = if stdenv.isDarwin then [ wxmac ] else wxPackages;
 
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
+
 in stdenv.mkDerivation ({
   name = "${baseName}-${version}"
     + optionalString javacSupport "-javac"
@@ -50,7 +53,15 @@ in stdenv.mkDerivation ({
 
   inherit src version;
 
-  nativeBuildInputs = [ autoconf makeWrapper perl gnum4 libxslt libxml2 ];
+  nativeBuildInputs = [
+    buildPackages.autoreconfHook
+    buildPackages.makeWrapper
+    buildPackages.perl
+    buildPackages.gnum4
+    buildPackages.libxslt
+    buildPackages.libxml2
+  ]
+    ++ optional isCross buildPackages.erlang;
 
   buildInputs = [ ncurses openssl ]
     ++ optionals wxSupport wxPackages2
@@ -85,7 +96,7 @@ in stdenv.mkDerivation ({
     ++ optional enableThreads "--enable-threads"
     ++ optional enableSmpSupport "--enable-smp-support"
     ++ optional enableKernelPoll "--enable-kernel-poll"
-    ++ optional enableHipe "--enable-hipe"
+    ++ optional (enableHipe && !isCross) "--enable-hipe"
     ++ optional javacSupport "--with-javac"
     ++ optional odbcSupport "--with-odbc=${unixODBC}"
     ++ optional wxSupport "--enable-wx"
