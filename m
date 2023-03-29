From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] google-cloud-sdk: add libxcrypto-legacy to buildInputs
Date: Wed, 29 Mar 2023 21:47:55 +0000
Message-ID: <223806.patch.6f79ef38845b@nixpkgs.nixlore.dev>
In-Reply-To: <223806@nixpkgs.nixlore.dev>
References: <223806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223806/commits/6f79ef38845b5e4f432c9b2adc457aaa9628cdfe
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/google-cloud-sdk/components.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/admin/google-cloud-sdk/components.nix b/pkgs/tools/admin/google-cloud-sdk/components.nix
index a0ff00aafc92..3e94f0e161c4 100644
--- a/pkgs/tools/admin/google-cloud-sdk/components.nix
+++ b/pkgs/tools/admin/google-cloud-sdk/components.nix
@@ -5,6 +5,7 @@
 , snapshotPath
 , autoPatchelfHook
 , python3
+, libxcrypt-legacy
 , ...
 }:
 
@@ -164,6 +165,7 @@ let
       nativeBuildInputs = [
         python3
         stdenv.cc.cc
+        libxcrypt-legacy
       ] ++ lib.optionals stdenv.isLinux [
         autoPatchelfHook
       ];
