From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixops_unstable: Fall back to "dirty" when rev missing
Date: Thu, 03 Mar 2022 11:55:03 +0000
Message-ID: <162612.patch.5b4c63172c62@nixpkgs.nixlore.dev>
In-Reply-To: <162612@nixpkgs.nixlore.dev>
References: <162612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162612/commits/5b4c63172c625e9bae11ce6fbb7aeea161c097bb
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doesn't occur with generated code, but makes it easy to temporarily
set the source to a path in the `poetry-git-overlay.nix` file.
---
 pkgs/applications/networking/cluster/nixops/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/cluster/nixops/default.nix b/pkgs/applications/networking/cluster/nixops/default.nix
index 79b0a8cbda48..1f08aad53e4e 100644
--- a/pkgs/applications/networking/cluster/nixops/default.nix
+++ b/pkgs/applications/networking/cluster/nixops/default.nix
@@ -18,7 +18,7 @@ let
 
             nixops = super.nixops.overridePythonAttrs (
               old: {
-                version = "${old.version}-pre-${lib.substring 0 7 super.nixops.src.rev}";
+                version = "${old.version}-pre-${lib.substring 0 7 super.nixops.src.rev or "dirty"}";
 
                 postPatch = ''
                   substituteInPlace nixops/args.py --subst-var version
