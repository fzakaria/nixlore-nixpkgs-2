From: "JR Boyens" <jboyens@fooninja.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: add libxcrypt-legacy
Date: Tue, 28 Mar 2023 18:56:12 +0000
Message-ID: <223615.patch.458306a75177@nixpkgs.nixlore.dev>
In-Reply-To: <223615@nixpkgs.nixlore.dev>
References: <223615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223615/commits/458306a751776070fe337ab5f6439f2245389d85
X-GitHub-Login: jboyens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/components.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.nix b/pkgs/tools/admin/google-cloud-sdk/components.nix
index a0ff00aafc92..4f13bca3a20c 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/components.nix
@@ -5,6 +5,7 @@
 , snapshotPath
 , autoPatchelfHook
 , python3
+, libxcrypt-legacy
 , ...
 }:
 
@@ -167,6 +168,9 @@ let
       ] ++ lib.optionals stdenv.isLinux [
         autoPatchelfHook
       ];
+      buildInputs = [
+        libxcrypt-legacy
+      ];
       passthru = {
         dependencies = filterForSystem dependencies;
       };
