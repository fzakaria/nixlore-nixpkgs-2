From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/32] github-copilot-cli: enable version check
Date: Sun, 13 Dec 2026 18:40:45 +0000
Message-ID: <601965.patch.5e8813a279d2@nixpkgs.nixlore.dev>
In-Reply-To: <601965@nixpkgs.nixlore.dev>
References: <601965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601965/commits/5e8813a279d229ceb5c3e06b4bbcf566b9dab296
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia3563e4cf0716c1eb70383faba754e1a6a6a6964
---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index 22e1eea60fa1..95b30aa41f59 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : "${lib.makeBinPath [ bash ]}"
   '';
 
+  doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = ./update.sh;
