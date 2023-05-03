From: "Rynn Blackmon" <Luabee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] Install static libraries into `$static->$dev->$out`
Date: Wed, 03 May 2023 18:53:09 +0000
Message-ID: <229725.patch.ca470ce9ae9f@nixpkgs.nixlore.dev>
In-Reply-To: <229725@nixpkgs.nixlore.dev>
References: <229725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229725/commits/ca470ce9ae9fe333fffd36728c209736ae3378b0
X-GitHub-Login: Luabee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During `preFixup`, static libraries (`lib/*.a`) are now installed to the `$static` output if it exists, or the `$dev` output if that exists, or just to `$out` as usual.

This will make it easier to prevent static libs making it into system closures.
---
 pkgs/build-support/setup-hooks/multiple-outputs.sh | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index 8a62c57dbd07..973cfdcf3b28 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -54,6 +54,10 @@ _overrideFirst outputInclude "$outputDev"
 # so-libs are often among the main things to keep, and so go to $out
 _overrideFirst outputLib "lib" "out"
 
+# static library files shouldn't be installed adjacent to dynamic libs, since
+# they are only ever used at build-time. Put them in $dev.
+_overrideFirst outputStatic "static" "$outputDev"
+
 _overrideFirst outputDoc "doc" "out"
 _overrideFirst outputDevdoc "devdoc" REMOVE # documentation for developers
 # man and info pages are small and often useful to distribute with binaries
@@ -166,6 +170,7 @@ _multioutDocs() {
 _multioutDevs() {
     if [ "$(getAllOutputNames)" = "out" ] || [ -z "${moveToDev-1}" ]; then return; fi;
     moveToOutput include "${!outputInclude}"
+    moveToOutput "lib/*.a" "${!outputStatic}"
     # these files are sometimes provided even without using the corresponding tool
     moveToOutput lib/pkgconfig "${!outputDev}"
     moveToOutput share/pkgconfig "${!outputDev}"
