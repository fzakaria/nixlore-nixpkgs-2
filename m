From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] llvm: use versionhistory.googleapis.com over omahaproxy.appspot.com
Date: Sat, 08 Apr 2023 11:06:48 +0000
Message-ID: <225281.patch.7b9110eba41f@nixpkgs.nixlore.dev>
In-Reply-To: <225281@nixpkgs.nixlore.dev>
References: <225281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225281/commits/7b9110eba41fdf7a4b6c0aa75161a5a70959c39f
X-GitHub-Login: networkException
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version information previously available at omahaproxy.appspot.com will
have to be retrieved from versionhistory.googleapis.com in the future.

See https://groups.google.com/a/chromium.org/g/chromium-dev/c/uH-nFrOLWtE/m/PhUj_inyAQAJ
See https://github.com/ungoogled-software/ungoogled-chromium/pull/2260
---
 pkgs/development/compilers/llvm/update-git.py | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/llvm/update-git.py b/pkgs/development/compilers/llvm/update-git.py
index 488f415f4394..b5e900df502b 100755
--- a/pkgs/development/compilers/llvm/update-git.py
+++ b/pkgs/development/compilers/llvm/update-git.py
@@ -18,14 +18,10 @@ DEFAULT_NIX = os.path.join(os.path.dirname(os.path.abspath(__file__)), 'git/defa
 
 
 def get_latest_chromium_build():
-    HISTORY_URL = 'https://omahaproxy.appspot.com/history?os=linux'
-    print(f'GET {HISTORY_URL}')
-    with urlopen(HISTORY_URL) as resp:
-        builds = csv.DictReader(iterdecode(resp, 'utf-8'))
-        for build in builds:
-            if build['channel'] != 'dev':
-                continue
-            return build
+    RELEASES_URL = 'https://versionhistory.googleapis.com/v1/chrome/platforms/linux/channels/dev/versions/all/releases?filter=endtime=none&order_by=version%20desc'
+    print(f'GET {RELEASES_URL}')
+    with urlopen(RELEASES_URL) as resp:
+        return json.load(resp)['releases'][0]
 
 
 def get_file_revision(revision, file_path):
