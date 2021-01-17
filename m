From: "Monson Shao" <holymonson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] setup-hooks/multiple-outputs.sh: fallback to REMOVE if out isn't in outputs
Date: Sun, 17 Jan 2021 05:03:31 +0000
Message-ID: <109599.patch.50d8abb8228a@nixpkgs.nixlore.dev>
In-Reply-To: <109599@nixpkgs.nixlore.dev>
References: <109599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109599/commits/50d8abb8228a58e1c005f3be77b2d70e2ee40008
X-GitHub-Login: holymonson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typically out is in outputs, but for split packages it's not. In that case
maintainer should handle outputs themself, so fallback removing default outputs.

Fix #16182
---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index bfa47e3b20e1..7b397bdeb83e 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -29,15 +29,18 @@ _overrideFirst() {
 # The variables are global to be usable anywhere during the build.
 # Typical usage in package is defining outputBin = "dev";
 
-_overrideFirst outputDev "dev" "out"
-_overrideFirst outputBin "bin" "out"
+# Typically out is in outputs, but for split packages it's not. In that case
+# maintainer should handle outputs themself, so fallback removing default outputs.
+
+_overrideFirst outputDev "dev" "out" REMOVE
+_overrideFirst outputBin "bin" "out" REMOVE
 
 _overrideFirst outputInclude "$outputDev"
 
 # so-libs are often among the main things to keep, and so go to $out
-_overrideFirst outputLib "lib" "out"
+_overrideFirst outputLib "lib" "out" REMOVE
 
-_overrideFirst outputDoc "doc" "out"
+_overrideFirst outputDoc "doc" "out" REMOVE
 _overrideFirst outputDevdoc "devdoc" REMOVE # documentation for developers
 # man and info pages are small and often useful to distribute with binaries
 _overrideFirst outputMan "man" "$outputBin"
