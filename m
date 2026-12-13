From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] os-agent: set main.version to finalAttrs.version
Date: Sun, 13 Dec 2026 11:56:22 +0000
Message-ID: <601813.patch.5403472baa97@nixpkgs.nixlore.dev>
In-Reply-To: <601813@nixpkgs.nixlore.dev>
References: <601813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601813/commits/5403472baa976650c24a8172e88b34a6ab502130
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: I4ff90e14b0da529b871e54aad8db8b776a6a6964
---
 pkgs/by-name/os/os-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/os/os-agent/package.nix b/pkgs/by-name/os/os-agent/package.nix
index b437cfc5b91f..5c656a9dfcb3 100644
--- a/pkgs/by-name/os/os-agent/package.nix
+++ b/pkgs/by-name/os/os-agent/package.nix
@@ -19,7 +19,7 @@ buildGoModule (finalAttrs: {
   vendorHash = "sha256-HMf6K0TZzi3qXibPdeYLzrGdxPHrSxft+fCDzNChu/4=";
 
   ldflags = [
-    "-X main.version="
+    "-X main.version=${finalAttrs.version}"
   ];
 
   passthru = {
