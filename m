From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ssh-mitm: fix paramiko 3.1.0 override
Date: Sat, 23 Sep 2023 01:18:38 +0000
Message-ID: <256796.patch.436774162095@nixpkgs.nixlore.dev>
In-Reply-To: <256796@nixpkgs.nixlore.dev>
References: <256796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256796/commits/436774162095f80e859fbca9003cdb9a9313db6c
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ssh-mitm/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/ssh-mitm/default.nix b/pkgs/tools/security/ssh-mitm/default.nix
index 9d40f86354b5..01ea39b83d6a 100644
--- a/pkgs/tools/security/ssh-mitm/default.nix
+++ b/pkgs/tools/security/ssh-mitm/default.nix
@@ -6,14 +6,20 @@
 let
   py = python3.override {
     packageOverrides = self: super: {
-      paramiko = super.paramiko.overridePythonAttrs (oldAttrs: rec {
+      # https://github.com/ssh-mitm/ssh-mitm/issues/143
+      paramiko = (super.paramiko.override {
+        pytest-relaxed = null;
+      }).overridePythonAttrs (oldAttrs: rec {
         version = "3.1.0";
         src = oldAttrs.src.override {
           inherit version;
           hash = "sha256-aVD6ymgZrNMhnUrmlKI8eofuONCE9wwXJLDA27i3V2k=";
         };
-        patches = [ ];
-        propagatedBuildInputs = oldAttrs.propagatedBuildInputs ++ [ python3.pkgs.icecream ];
+        disabledTestPaths = [
+          # requires pytest-relaxed
+          "tests/test_client.py"
+          "tests/test_ssh_gss.py"
+        ];
       });
     };
   };
