From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Tue, 15 Jun 2021 18:38:10 +0000
Message-ID: <126979.patch.f3b913e07cc8@nixpkgs.nixlore.dev>
In-Reply-To: <126979@nixpkgs.nixlore.dev>
References: <126979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126979/commits/f3b913e07cc839f8a842662a8df8bed4364ea2d3
X-GitHub-Login: NANASHI0X74
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/flutter/default.nix |  3 +--
 pkgs/development/interpreters/dart/default.nix | 18 ++++++------------
 2 files changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/compilers/flutter/default.nix b/pkgs/development/compilers/flutter/default.nix
index 978e804f8acc..f7dc6f8e87c3 100644
--- a/pkgs/development/compilers/flutter/default.nix
+++ b/pkgs/development/compilers/flutter/default.nix
@@ -14,8 +14,7 @@ in
     inherit dart version;
     pname = "flutter";
     src = fetchurl {
-      url =
-        "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";
+      url = "https://storage.googleapis.com/flutter_infra/releases/${channel}/linux/${filename}";
       sha256 = "009pwk2casz10gibgjpz08102wxmkq9iq3994b3c2q342g6526g0";
     };
     patches = getPatches ./patches;
diff --git a/pkgs/development/interpreters/dart/default.nix b/pkgs/development/interpreters/dart/default.nix
index 1969d7d28923..1d6abb59504e 100644
--- a/pkgs/development/interpreters/dart/default.nix
+++ b/pkgs/development/interpreters/dart/default.nix
@@ -14,23 +14,19 @@
   in
   {
     "${version}-x86_64-darwin" = fetchurl {
-      url =
-        "${base}/stable/release/${version}/sdk/dartsdk-macos-${x86_64}-release.zip";
+      url = "${base}/stable/release/${version}/sdk/dartsdk-macos-${x86_64}-release.zip";
       sha256 = "0kb6r2rmp5d0shvgyy37fmykbgww8qaj4f8k79rmqfv5lwa3izya";
     };
     "${version}-x86_64-linux" = fetchurl {
-      url =
-        "${base}/stable/release/${version}/sdk/dartsdk-linux-${x86_64}-release.zip";
+      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${x86_64}-release.zip";
       sha256 = "0zq8wngyrw01wjc5s6w1vz2jndms09ifiymjjixxby9k41mr6jrq";
     };
     "${version}-i686-linux" = fetchurl {
-      url =
-        "${base}/stable/release/${version}/sdk/dartsdk-linux-${i686}-release.zip";
+      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${i686}-release.zip";
       sha256 = "0zv4q8xv2i08a6izpyhhnil75qhs40m5mgyvjqjsswqkwqdf7lkj";
     };
     "${version}-aarch64-linux" = fetchurl {
-      url =
-        "${base}/stable/release/${version}/sdk/dartsdk-linux-${aarch64}-release.zip";
+      url = "${base}/stable/release/${version}/sdk/dartsdk-linux-${aarch64}-release.zip";
       sha256 = "0bb9jdmg5p608jmmiqibp13ydiw9avgysxlmljvgsl7wl93j6rgc";
     };
   }
@@ -45,8 +41,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [ unzip ];
 
-  src = sources."${version}-${stdenv.hostPlatform.system}" or (throw
-    "unsupported version/system: ${version}/${stdenv.hostPlatform.system}");
+  src = sources."${version}-${stdenv.hostPlatform.system}" or (throw "unsupported version/system: ${version}/${stdenv.hostPlatform.system}");
 
   installPhase = ''
     mkdir -p $out
@@ -62,8 +57,7 @@ stdenv.mkDerivation {
   meta = with lib; {
     homepage = "https://www.dartlang.org/";
     maintainers = with maintainers; [ grburst thiagokokada ];
-    description =
-      "Scalable programming language, with robust libraries and runtimes, for building web, server, and mobile apps";
+    description = "Scalable programming language, with robust libraries and runtimes, for building web, server, and mobile apps";
     longDescription = ''
       Dart is a class-based, single inheritance, object-oriented language
       with C-style syntax. It offers compilation to JavaScript, interfaces,
