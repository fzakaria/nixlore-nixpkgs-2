From: =?utf-8?q?Antti_Ker=C3=A4nen?= <detegr@rbx.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pass: add option for using wtype instead of ydotool
Date: Tue, 10 Jan 2023 19:39:26 +0000
Message-ID: <210083.patch.da6ed22319cb@nixpkgs.nixlore.dev>
In-Reply-To: <210083@nixpkgs.nixlore.dev>
References: <210083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210083/commits/da6ed22319cb65351941b2a3af6b100529842044
X-GitHub-Login: Detegr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wtype is an alternative for ydotool (which is a Wayland alternative for
xdotool) that does not need a background daemon to work.
---
 pkgs/tools/security/pass/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix      | 6 ++++++
 2 files changed, 10 insertions(+)

diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index afb6d2e0dc31..be56816cf28a 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -111,6 +111,10 @@ stdenv.mkDerivation rec {
     # Ensure all dependencies are in PATH
     wrapProgram $out/bin/pass \
       --prefix PATH : "${wrapperPath}"
+  '' + lib.optionalString (ydotool == pkgs.wtype) ''
+    # Replace ydotool with wtype
+    substituteInPlace $out/bin/passmenu --replace \
+      "ydotool type --file" "${pkgs.wtype}/bin/wtype"
   '' + lib.optionalString dmenuSupport ''
     # We just wrap passmenu with the same PATH as pass. It doesn't
     # need all the tools in there but it doesn't hurt either.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f0caa502c84c..88cdfe2f833f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3274,6 +3274,12 @@ with pkgs;
     pass = pass-wayland;
   };
 
+  pass-wayland-wtype = callPackage ../tools/security/pass {
+    waylandSupport = true;
+    pass = pass-wayland;
+    ydotool = wtype;
+  };
+
   passExtensions = recurseIntoAttrs pass.extensions;
 
   pdepend = callPackage ../development/php-packages/pdepend { };
