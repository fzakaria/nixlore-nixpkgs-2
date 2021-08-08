From: "DavHau" <hsngrmpf+github@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] cryptpad: add comment about EOL dependencies
Date: Sun, 08 Aug 2021 23:58:47 +0000
Message-ID: <133202.patch.6a168094bc04@nixpkgs.nixlore.dev>
In-Reply-To: <133202@nixpkgs.nixlore.dev>
References: <133202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133202/commits/6a168094bc040437c851c2cc3cf0e8371d1a55b5
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/cryptpad/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/servers/web-apps/cryptpad/default.nix b/pkgs/servers/web-apps/cryptpad/default.nix
index 3d6c4ef55419..3cb15c1e9765 100644
--- a/pkgs/servers/web-apps/cryptpad/default.nix
+++ b/pkgs/servers/web-apps/cryptpad/default.nix
@@ -20,6 +20,8 @@ let
   }).overrideAttrs (old: {
     bowerPackages = old.bowerPackages.override (old_: {
       # add missing dependencies:
+      # Those dependencies are EOL and they are not installed by buildBowerComponents,
+      # but they are required, otherwise the resolver crashes.
       # * add the second jquery ~2.1.0 entry
       # * add the second bootstrap ~3.1.1 entry
       paths = old_.paths ++ [
