From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umbriel: install shell completions
Date: Sun, 13 Dec 2026 23:48:16 +0000
Message-ID: <602124.patch.f71a566788fa@nixpkgs.nixlore.dev>
In-Reply-To: <602124@nixpkgs.nixlore.dev>
References: <602124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602124/commits/f71a566788fab6d4e4cecc10eeb740e0104f55e7
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umbriel/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
index c61319f982d0..29908a2dc8ed 100644
--- a/pkgs/by-name/um/umbriel/package.nix
+++ b/pkgs/by-name/um/umbriel/package.nix
@@ -28,6 +28,7 @@
   tomlplusplus,
   nlohmann_json,
   xwayland,
+  installShellFiles,
   makeBinaryWrapper,
   versionCheckHook,
   nix-update-script,
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     wayland-scanner
     bashInteractive
+    installShellFiles
   ];
 
   buildInputs = [
@@ -87,6 +89,12 @@ stdenv.mkDerivation (finalAttrs: {
     fi
     wrapProgram $out/bin/umbriel \
       --prefix PATH : ${lib.makeBinPath [ xwayland ]}
+  ''
+  + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd umbriel \
+      --bash <($out/bin/umbriel completions bash) \
+      --zsh <($out/bin/umbriel completions zsh) \
+      --fish <($out/bin/umbriel completions fish)
   '';
 
   doCheck = true;
