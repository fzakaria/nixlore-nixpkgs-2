From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dvc: update optional dependencies
Date: Mon, 04 Jul 2022 16:08:20 +0000
Message-ID: <180137.patch.e5cded3294e8@nixpkgs.nixlore.dev>
In-Reply-To: <180137@nixpkgs.nixlore.dev>
References: <180137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180137/commits/e5cded3294e84e05c34513f5668cc0f87db3140a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/dvc/default.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/version-management/dvc/default.nix b/pkgs/applications/version-management/dvc/default.nix
index 721c8d9592c2..e3e0cb319014 100644
--- a/pkgs/applications/version-management/dvc/default.nix
+++ b/pkgs/applications/version-management/dvc/default.nix
@@ -98,12 +98,18 @@ buildPythonApplication rec {
     zc_lockfile
   ] ++ lib.optional enableGoogle [
     google-cloud-storage
+    gcsfs
   ] ++ lib.optional enableAWS [
+    aiobotocore
     boto3
+    s3fs
   ] ++ lib.optional enableAzure [
-    azure-storage-blob
+    # adlfs
+    azure-identity
+    knack
   ] ++ lib.optional enableSSH [
-    paramiko
+    bcrypt
+    sshfs
   ] ++ lib.optionals (pythonOlder "3.8") [
     importlib-metadata
   ] ++ lib.optionals (pythonOlder "3.9") [
