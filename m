From: "faukah" <fau@faukah.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaylock-plugin: enable existing versionCheckHook
Date: Sun, 13 Dec 2026 13:32:36 +0000
Message-ID: <601857.patch.bacb3aab6b8f@nixpkgs.nixlore.dev>
In-Reply-To: <601857@nixpkgs.nixlore.dev>
References: <601857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601857/commits/bacb3aab6b8f954abadd4cb9d61e9b7a11b5c1d5
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: faukah <fau@faukah.com>
Change-Id: Ia0eee872f317ff5dba6c9c1d10891dab6a6a6964
---
 pkgs/by-name/sw/swaylock-plugin/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sw/swaylock-plugin/package.nix b/pkgs/by-name/sw/swaylock-plugin/package.nix
index 7b3b64913936..bbb0b1d7c8b0 100644
--- a/pkgs/by-name/sw/swaylock-plugin/package.nix
+++ b/pkgs/by-name/sw/swaylock-plugin/package.nix
@@ -33,6 +33,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
   depsBuildBuild = [ pkg-config ];
+
+  doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
