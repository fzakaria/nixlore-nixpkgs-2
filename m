From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] sudo-rs: Set `passthru.updateScript`
Date: Fri, 08 Sep 2023 23:16:44 +0000
Message-ID: <254123.patch.fdd277ba6184@nixpkgs.nixlore.dev>
In-Reply-To: <254123@nixpkgs.nixlore.dev>
References: <254123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254123/commits/fdd277ba61849e0e9375c5d7ad53995201c50b44
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/sudo-rs/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/tools/security/sudo-rs/default.nix b/pkgs/tools/security/sudo-rs/default.nix
index 6730cdf1869f..d4621e229225 100644
--- a/pkgs/tools/security/sudo-rs/default.nix
+++ b/pkgs/tools/security/sudo-rs/default.nix
@@ -3,6 +3,7 @@
 , fetchFromGitHub
 , fetchpatch
 , installShellFiles
+, nix-update-script
 , pam
 , pandoc
 , rustPlatform
@@ -72,6 +73,8 @@ rustPlatform.buildRustPackage rec {
     "su::context::tests::invalid_shell"
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = with lib; {
     description = "A memory safe implementation of sudo and su.";
     homepage = "https://github.com/memorysafety/sudo-rs";
