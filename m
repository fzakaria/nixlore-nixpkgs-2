From: =?utf-8?q?=E7=99=BE=E5=9C=B0_=E5=B8=8C=E7=95=99=E8=80=B6?= <65301509+KiruyaMomochi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] microsoft-edge: use uncompressed package file
Date: Fri, 03 Mar 2023 19:51:27 +0000
Message-ID: <219395.patch.31587857814b@nixpkgs.nixlore.dev>
In-Reply-To: <219395@nixpkgs.nixlore.dev>
References: <219395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219395/commits/31587857814b3c55bd82e3b2c85863edf0b6e0e4
X-GitHub-Login: KiruyaMomochi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/browsers/microsoft-edge/update.py             | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/microsoft-edge/update.py b/pkgs/applications/networking/browsers/microsoft-edge/update.py
index a5e54e7c7acd..118825fd181f 100755
--- a/pkgs/applications/networking/browsers/microsoft-edge/update.py
+++ b/pkgs/applications/networking/browsers/microsoft-edge/update.py
@@ -11,10 +11,9 @@ from debian.debian_support import Version
 
 
 def packages():
-    packages_url = 'https://packages.microsoft.com/repos/edge/dists/stable/main/binary-amd64/Packages.gz'
+    packages_url = 'https://packages.microsoft.com/repos/edge/dists/stable/main/binary-amd64/Packages'
     handle = request.urlopen(packages_url)
-    data = gzip.GzipFile(fileobj=handle).read()
-    return data
+    return handle
 
 
 def latest_packages(packages: bytes):
