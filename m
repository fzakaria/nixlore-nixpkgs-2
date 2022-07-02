From: "viq" <vicviq@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix salt with ZeroMQ 23.0.0 and newer
Date: Sat, 02 Jul 2022 17:31:04 +0000
Message-ID: <179930.patch.bd2caca375c2@nixpkgs.nixlore.dev>
In-Reply-To: <179930@nixpkgs.nixlore.dev>
References: <179930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179930/commits/bd2caca375c2e5607fed6e117d9dd0bef808aaa0
X-GitHub-Login: viq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/saltstack/salt/commit/6ec8b90e402ff3fa8f27c7da70ece898592416bc
---
 pkgs/tools/admin/salt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/tools/admin/salt/default.nix b/pkgs/tools/admin/salt/default.nix
index bac3bca4cc6b..1a30548f3cc4 100644
--- a/pkgs/tools/admin/salt/default.nix
+++ b/pkgs/tools/admin/salt/default.nix
@@ -1,6 +1,7 @@
 { lib
 , python3
 , openssl
+, fetchpatch
   # Many Salt modules require various Python modules to be installed,
   # passing them in this array enables Salt to find them.
 , extraInputs ? []
@@ -29,6 +30,10 @@ python3.pkgs.buildPythonApplication rec {
 
   patches = [
     ./fix-libcrypto-loading.patch
+    (fetchpatch {
+      url = "https://github.com/saltstack/salt/commit/6ec8b90e402ff3fa8f27c7da70ece898592416bc.patch";
+      hash = "sha256-OQCJeG12cp2EZ0BErp6yqsqhv023923rVFDHAFUfF6c=";
+    })
   ];
 
   postPatch = ''
