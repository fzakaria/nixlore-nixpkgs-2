From: "Maciek Starzyk" <mstarzyk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] nodePackages.readability-cli: do not patch a deno shebang line
Date: Thu, 12 Jan 2023 12:30:26 +0000
Message-ID: <210346.patch.ee2571e8fe22@nixpkgs.nixlore.dev>
In-Reply-To: <210346@nixpkgs.nixlore.dev>
References: <210346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210346/commits/ee2571e8fe2222725e74547cd898654429ae7a22
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/node-packages/overrides.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
index 32d046d143af..6b14a4612b1a 100644
--- a/pkgs/development/node-packages/overrides.nix
+++ b/pkgs/development/node-packages/overrides.nix
@@ -445,6 +445,18 @@ final: prev: {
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
