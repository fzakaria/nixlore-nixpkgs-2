From: "Sarah" <cid+git@cid-chan.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: S3 backups fail with "boto" not being found.
Date: Tue, 24 May 2022 07:14:06 +0000
Message-ID: <174247.patch.ad13d56c999b@nixpkgs.nixlore.dev>
In-Reply-To: <174247@nixpkgs.nixlore.dev>
References: <174247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174247/commits/ad13d56c999ba3d3b8c796b756b1c8b6127d1e85
X-GitHub-Login: cid-chan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that duplicity needs boto instead of boto3.
They apparently have different packages.

I decided to keep both,
as there may be another backend depending on it.
---
 pkgs/tools/backup/duplicity/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/backup/duplicity/default.nix b/pkgs/tools/backup/duplicity/default.nix
index 232108d8e9f2..4d83b693075b 100644
--- a/pkgs/tools/backup/duplicity/default.nix
+++ b/pkgs/tools/backup/duplicity/default.nix
@@ -70,6 +70,7 @@ pythonPackages.buildPythonApplication rec {
 
   pythonPath = with pythonPackages; [
     b2sdk
+    boto
     boto3
     cffi
     cryptography
