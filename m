From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] slsa-verifier: do not set GO111MODULE explicitly
Date: Fri, 22 Sep 2023 20:44:07 +0000
Message-ID: <256761.patch.4a9fc1744f93@nixpkgs.nixlore.dev>
In-Reply-To: <256761@nixpkgs.nixlore.dev>
References: <256761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256761/commits/4a9fc1744f937b84ea641a3d97beeba4935f772b
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GO111MODULE is set to "on" by default in buildGoModule.
---
 pkgs/tools/security/slsa-verifier/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/security/slsa-verifier/default.nix b/pkgs/tools/security/slsa-verifier/default.nix
index 4e93f484e284..7efb9f1dd922 100644
--- a/pkgs/tools/security/slsa-verifier/default.nix
+++ b/pkgs/tools/security/slsa-verifier/default.nix
@@ -17,7 +17,6 @@ buildGoModule rec {
   vendorHash = "sha256-TwPbxoNu9PYAFEbUT5htyUY1RbkGow712ARJW6y496E=";
 
   CGO_ENABLED = 0;
-  GO111MODULE = "on";
 
   subPackages = [ "cli/slsa-verifier" ];
 
