From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] crosvm.updateScript: update repo URL
Date: Mon, 16 May 2022 11:50:29 +0000
Message-ID: <173255.patch.10593c85608c@nixpkgs.nixlore.dev>
In-Reply-To: <173255@nixpkgs.nixlore.dev>
References: <173255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173255/commits/10593c85608ccf9c4cb5bd2bfcab0930b25bf303
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromium.googlesource.com/chromiumos/platform/crosvm/+/ed7d455a4364671d8dfaf2d3e65d25128861f650
---
 pkgs/applications/virtualization/crosvm/update.py          | 5 +----
 pkgs/applications/virtualization/crosvm/upstream-info.json | 2 +-
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/virtualization/crosvm/update.py b/pkgs/applications/virtualization/crosvm/update.py
index be9de54031b2..825b7b0bb239 100755
--- a/pkgs/applications/virtualization/crosvm/update.py
+++ b/pkgs/applications/virtualization/crosvm/update.py
@@ -10,9 +10,6 @@ import subprocess
 from os.path import abspath, dirname, splitext
 from urllib.request import urlopen
 
-git_path = 'chromiumos/platform/crosvm'
-git_root = 'https://chromium.googlesource.com/'
-
 # CrOS version numbers look like this:
 # [<chrome-major-version>.]<tip-build>.<branch-build>.<branch-branch-build>
 #
@@ -50,7 +47,7 @@ with urlopen(f'https://chromium.googlesource.com/chromiumos/platform/crosvm/+log
 # can be passed straight to fetchGit when imported by Nix.
 argv = ['nix-prefetch-git',
         '--fetch-submodules',
-        '--url', git_root + git_path,
+        '--url', 'https://chromium.googlesource.com/crosvm/crosvm',
         '--rev', f'refs/heads/{release_branch}']
 output = subprocess.check_output(argv)
 data['src'] = json.loads(output.decode('utf-8'))
diff --git a/pkgs/applications/virtualization/crosvm/upstream-info.json b/pkgs/applications/virtualization/crosvm/upstream-info.json
index 70ccec3380dd..8472e854e599 100644
--- a/pkgs/applications/virtualization/crosvm/upstream-info.json
+++ b/pkgs/applications/virtualization/crosvm/upstream-info.json
@@ -1,7 +1,7 @@
 {
   "version": "103.3",
   "src": {
-    "url": "https://chromium.googlesource.com/chromiumos/platform/crosvm",
+    "url": "https://chromium.googlesource.com/crosvm/crosvm",
     "rev": "e7db3a5cc78ca90ab06aadd5f08bb151090269b6",
     "date": "2022-06-01T00:13:12+00:00",
     "path": "/nix/store/r08jyffmjdq38f8yy57v8wgfjiil6586-crosvm",
