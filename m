From: "Lyle Mantooth" <lyle@menteeth.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] elixir: cross compile support
Date: Tue, 21 Mar 2023 18:32:34 +0000
Message-ID: <222407.patch.86fa7216d5dd@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407/commits/86fa7216d5dd0d838dc56cf4862b4770cd5aa723
X-GitHub-Login: IslandUsurper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/elixir/generic-builder.nix      | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index 5b7da9856fe1..20b92009fc5e 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -15,6 +15,7 @@
   lib,
   makeWrapper,
   nix-update-script,
+  pkgsBuildHost,
   stdenv,
 }:
 
@@ -31,17 +32,22 @@ let
     versionOlder
     ;
 
+  otpVersion = getVersion erlang;
+
   compatibilityMsg = ''
     Unsupported elixir and erlang OTP combination.
 
     elixir ${version}
-    erlang OTP ${getVersion erlang} is not >= ${minimumOTPVersion} ${
+    erlang OTP ${otpVersion} is not >= ${minimumOTPVersion} ${
       optionalString (maximumOTPVersion != null) "and <= ${maximumOTPVersion}"
     }
 
     See https://hexdocs.pm/elixir/${version}/compatibility-and-deprecations.html
   '';
 
+  erlBuilder = pkgsBuildHost.beam_minimal.interpreters."erlang_${versions.major otpVersion}";
+  isCross = stdenv.hostPlatform != stdenv.buildPlatform;
+
   maxShiftMajor = toString ((toInt (versions.major maximumOTPVersion)) + 1);
   maxAssert =
     if (maximumOTPVersion == null) then
@@ -80,7 +86,13 @@ else
 
     inherit version debugInfo;
 
-    nativeBuildInputs = [ makeWrapper ];
+    strictDeps = true;
+
+    nativeBuildInputs = [
+      makeWrapper
+    ]
+    ++ (optionals isCross [ erlBuilder ])
+    ++ (optionals (!isCross) [ erlang ]);
     buildInputs = [ erlang ];
 
     env = {
