From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nodePackages.readability-cli: do not patch a deno shebang line
Date: Sun, 09 Apr 2023 05:10:24 +0000
Message-ID: <225374.patch.e8c9e7994b95@nixpkgs.nixlore.dev>
In-Reply-To: <225374@nixpkgs.nixlore.dev>
References: <225374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225374/commits/e8c9e7994b9534a081ea03a916f5a9ac0fbfc197
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ee2571e8fe2222725e74547cd898654429ae7a22)
---
 pkgs/development/node-packages/overrides.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 1d27f7f4ee89..5f4c6add2cda 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -453,6 +453,18 @@ final: prev: {
   };
 
   readability-cli = prev.readability-cli.override (oldAttrs: {
+    # Wrap src to fix this build error:
+    # > readability-cli/readable.ts: unsupported interpreter directive "#!/usr/bin/env -S deno..."
+    #
+    # Need to wrap the source, instead of patching in patchPhase, because
+    # buildNodePackage only unpacks sources in the installPhase.
+    src = stdenv.mkDerivation {
+      src = oldAttrs.src;
+      name = oldAttrs.name + "-src";
+      patchPhase = "chmod a-x readable.ts";
+      installPhase = ''cp -r . "$out"'';
+    };
+
     nativeBuildInputs = [ pkgs.pkg-config ];
     buildInputs = with pkgs; [
       pixman
