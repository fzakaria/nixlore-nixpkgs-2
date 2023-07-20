From: "Infinidoge" <infinidoge@inx.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] librewolf: allow addon sideloading
Date: Thu, 20 Jul 2023 23:22:23 +0000
Message-ID: <244591.patch.a997db8e4fd2@nixpkgs.nixlore.dev>
In-Reply-To: <244591@nixpkgs.nixlore.dev>
References: <244591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244591/commits/a997db8e4fd2339e75afec4ea0ccd13d83327bf2
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LibreWolf's build configuration[1] already disables addon sideloading,
so this isn't a change in behavior.

[1] https://codeberg.org/librewolf/source/src/commit/e5762e9d5badf50bbc72f578d01111ed6e92dd74/assets/mozconfig.new#L3
---
 pkgs/applications/networking/browsers/librewolf/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/browsers/librewolf/default.nix b/pkgs/applications/networking/browsers/librewolf/default.nix
index 49f48db6858f..1d1575090deb 100644
--- a/pkgs/applications/networking/browsers/librewolf/default.nix
+++ b/pkgs/applications/networking/browsers/librewolf/default.nix
@@ -10,6 +10,7 @@ in
   version = librewolf-src.packageVersion;
   src = librewolf-src.firefox;
   requireSigning = false;
+  allowAddonSideload = true;
   inherit (librewolf-src) extraConfigureFlags extraPatches extraPostPatch extraPassthru;
 
   meta = {
