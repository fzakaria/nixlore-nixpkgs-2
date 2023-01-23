From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/18] tests.pkg-configPackages: Filter out broken packages
Date: Mon, 23 Jan 2023 17:17:19 +0000
Message-ID: <212282.patch.04b06e83dc34@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282/commits/04b06e83dc3438512896abdb38b7d6a8dd8adb26
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages are only marked broken on specific platforms, so we
filter those out as well.

Consequently, this might not raise an error if the attribute value
needs to point to a different pkgs attribute, but this is not something
we can detect. For now, we'll have to rely on users of such pkg-config
packages to report that kind of error.

There's really not much we can do about this here.
---
 pkgs/test/pkg-config-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/test/pkg-config-packages.nix b/pkgs/test/pkg-config-packages.nix
index 8e4e5253f9b1..2d14d9402f0e 100644
--- a/pkgs/test/pkg-config-packages.nix
+++ b/pkgs/test/pkg-config-packages.nix
@@ -30,6 +30,13 @@ let
       # single test, which we want to do in `passthru.tests`, or interactively.
       null
 
+    else if ! pkg?meta.broken
+    then
+      throw "pkg-config module `${escapeNixIdentifier moduleName}` does not have a `meta.broken` attribute. This can't be right. Please check the attribute value for `${escapeNixIdentifier moduleName}` in `pkgs/top-level/pkg-config.packages.nix` in Nixpkgs."
+
+    else if pkg.meta.broken
+    then null
+
     else makePkgConfigTest moduleName pkg;
 
   makePkgConfigTest = moduleName: pkg: runCommand "check-pkg-config-${moduleName}" {
