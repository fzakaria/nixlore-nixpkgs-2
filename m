From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] php.mkExtension: make source name agnostic
Date: Sat, 30 Apr 2022 00:35:30 +0000
Message-ID: <170962.patch.03e31c533ce0@nixpkgs.nixlore.dev>
In-Reply-To: <170962@nixpkgs.nixlore.dev>
References: <170962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170962/commits/03e31c533ce0bc568d2aebed5847934d7224c735
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PHP obtained from Git contains files directly in the top-level directory,
which will be placed in Nix store. The generic builder will then copy it
to the /build sandbox as its basename with hash stripped (e.g. source/).
This breaks the assumption of `mkExtension`, which expects that PHP’s
source will be extracted into `php-«version»/` directory, since that
is what the release tarballs contain.

Let’s unset the `sourceRoot`, leaving it to `unpackPhase` to find
the source directory. Then, we will be able go to the extension
directory from there.

We use custom pre-configure phase so that both `postPatch` and
`preConfigure` is available to consumers.
---
 pkgs/top-level/php-packages.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 2210a080a72a..11189f2522d3 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -83,7 +83,6 @@ lib.makeScope pkgs.newScope (self: with self; {
       outputs = [ "out" "dev" ];
 
       inherit (php.unwrapped) version src;
-      sourceRoot = "php-${php.version}/ext/${name}";
 
       enableParallelBuilding = true;
 
@@ -96,8 +95,14 @@ lib.makeScope pkgs.newScope (self: with self; {
 
       inherit configureFlags internalDeps buildInputs zendExtension doCheck;
 
-      prePatch = "pushd ../..";
-      postPatch = "popd";
+      preConfigurePhases = [
+        "cdToExtensionRootPhase"
+      ];
+
+      cdToExtensionRootPhase = ''
+        # Go to extension source root.
+        cd "ext/${name}"
+      '';
 
       preConfigure = ''
         nullglobRestore=$(shopt -p nullglob)
