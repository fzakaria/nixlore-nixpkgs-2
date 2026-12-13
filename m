From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/32] droast: enable version check
Date: Sun, 13 Dec 2026 18:40:43 +0000
Message-ID: <601965.patch.f04080f9fd51@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965/commits/f04080f9fd515516f763f0d94dc4668e21179b5b
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I35f8a1f597f4b235072fb2a0be9d59526a6a6964
---
 pkgs/by-name/dr/droast/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dr/droast/package.nix b/pkgs/by-name/dr/droast/package.nix
index fc0803c215df..ac77d1ecad70 100644
--- a/pkgs/by-name/dr/droast/package.nix
+++ b/pkgs/by-name/dr/droast/package.nix
@@ -24,6 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # available from the release archive used by fetchFromGitHub.
   doCheck = false;
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
   versionCheckProgramArg = "--version";
 
