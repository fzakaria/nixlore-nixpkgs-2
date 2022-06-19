From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dvc: add missing dependency for GCS support
Date: Sun, 19 Jun 2022 17:22:37 +0000
Message-ID: <178263.patch.46e6ec7401c8@nixpkgs.nixlore.dev>
In-Reply-To: <178263@nixpkgs.nixlore.dev>
References: <178263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178263/commits/46e6ec7401c88d50290234fe35db3f0344922338
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

DVC's GCP support doesn't only depend on the Google Cloud Python SDK, but also GCSFS.
---
 pkgs/applications/version-management/dvc/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/dvc/default.nix b/pkgs/applications/version-management/dvc/default.nix
index 721c8d9592c2..f253d5e622f4 100644
--- a/pkgs/applications/version-management/dvc/default.nix
+++ b/pkgs/applications/version-management/dvc/default.nix
@@ -98,6 +98,7 @@ buildPythonApplication rec {
     zc_lockfile
   ] ++ lib.optional enableGoogle [
     google-cloud-storage
+    gcsfs
   ] ++ lib.optional enableAWS [
     boto3
   ] ++ lib.optional enableAzure [
