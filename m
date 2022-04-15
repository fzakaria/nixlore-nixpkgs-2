From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/31] cc-wrapper: Fix eval error
Date: Fri, 15 Apr 2022 20:54:48 +0000
Message-ID: <168830.patch.926679d08b05@nixpkgs.nixlore.dev>
In-Reply-To: <168830@nixpkgs.nixlore.dev>
References: <168830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168830/commits/926679d08b05f602abe5643ea3ee9f6c9bc66186
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 6aaee1e81ba8..e73821d29bfe 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -472,7 +472,7 @@ stdenv.mkDerivation {
     ''
 
     # TODO: categorize these and figure out a better place for them
-    + optionalString (hostPlatform.isCygwin || (hostPlatform.isx86_32 && hostPlatform.useLLVM)) ''
+    + optionalString (hostPlatform.isCygwin || (hostPlatform.isx86_32 && hostPlatform.useLLVM or false)) ''
       hardening_unsupported_flags+=" pic"
     '' + optionalString targetPlatform.isMinGW ''
       hardening_unsupported_flags+=" stackprotector fortify"
