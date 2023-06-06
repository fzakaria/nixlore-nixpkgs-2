From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browserpass: fix dynamic loader
Date: Tue, 06 Jun 2023 13:08:16 +0000
Message-ID: <236280.patch.4515145a5e0b@nixpkgs.nixlore.dev>
In-Reply-To: <236280@nixpkgs.nixlore.dev>
References: <236280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236280/commits/4515145a5e0bf1a10ff5d4bc831c902c30a09bf5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 33c50b885b0e8b64e7f3e0f08638f18caa8638cb)
---
 pkgs/tools/security/browserpass/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/security/browserpass/default.nix b/pkgs/tools/security/browserpass/default.nix
index 83f34e2f066f..ee774172f912 100644
--- a/pkgs/tools/security/browserpass/default.nix
+++ b/pkgs/tools/security/browserpass/default.nix
@@ -4,6 +4,7 @@
 , fetchFromGitHub
 , gnupg
 , makeWrapper
+, autoPatchelfHook
 }:
 
 buildGoModule rec {
@@ -17,7 +18,7 @@ buildGoModule rec {
     sha256 = "sha256-UZzOPRRiCUIG7uSSp9AEPMDN/+4cgyK47RhrI8oUx8U=";
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeWrapper autoPatchelfHook ];
 
   vendorHash = "sha256-CjuH4ANP2bJDeA+o+1j+obbtk5/NVLet/OFS3Rms4r0=";
 
