From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixosTests/minio: make sure editing root credentials restarts minio
Date: Tue, 14 Mar 2023 00:41:03 +0000
Message-ID: <221096.patch.4400f7d72ff5@nixpkgs.nixlore.dev>
In-Reply-To: <221096@nixpkgs.nixlore.dev>
References: <221096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221096/commits/4400f7d72ff5ce35d3be07cb7fd6906f5bcb4c9c
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/minio.nix | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/nixos/tests/minio.nix b/nixos/tests/minio.nix
index ad51f738d490..bbea6f523f34 100644
--- a/nixos/tests/minio.nix
+++ b/nixos/tests/minio.nix
@@ -18,6 +18,14 @@ let
       sio.seek(0)
       minioClient.put_object('test-bucket', 'test.txt', sio, sio_len, content_type='text/plain')
     '';
+    rootCredentialsFile = "/etc/nixos/minio-root-credentials";
+    credsPartial =  pkgs.writeText "minio-credentials-partial" ''
+      MINIO_ROOT_USER=${accessKey}
+    '';
+    credsFull =  pkgs.writeText "minio-credentials-full" ''
+      MINIO_ROOT_USER=${accessKey}
+      MINIO_ROOT_PASSWORD=${secretKey}
+    '';
 in {
   name = "minio";
   meta = with pkgs.lib.maintainers; {
@@ -28,10 +36,7 @@ in {
     machine = { pkgs, ... }: {
       services.minio = {
         enable = true;
-        rootCredentialsFile = pkgs.writeText "minio-credentials" ''
-          MINIO_ROOT_USER=${accessKey}
-          MINIO_ROOT_PASSWORD=${secretKey}
-        '';
+        inherit rootCredentialsFile;
       };
       environment.systemPackages = [ pkgs.minio-client ];
 
@@ -41,7 +46,15 @@ in {
   };
 
   testScript = ''
+    import time
+
     start_all()
+    # simulate manually editing root credentials file
+    machine.wait_for_unit("multi-user.target")
+    machine.copy_from_host("${credsPartial}", "${rootCredentialsFile}")
+    time.sleep(3)
+    machine.copy_from_host("${credsFull}", "${rootCredentialsFile}")
+
     machine.wait_for_unit("minio.service")
     machine.wait_for_open_port(9000)
 
