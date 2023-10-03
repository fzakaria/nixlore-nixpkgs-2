From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] electron: change directory to update script to place cache relative to it
Date: Tue, 03 Oct 2023 18:27:49 +0000
Message-ID: <258843.patch.5d57a1c6f405@nixpkgs.nixlore.dev>
In-Reply-To: <258843@nixpkgs.nixlore.dev>
References: <258843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258843/commits/5d57a1c6f4050c9e071e4242096913c5fd61198a
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/electron/update.py | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/electron/update.py b/pkgs/development/tools/electron/update.py
index adcf986ec0ee..60b5a43d6674 100755
--- a/pkgs/development/tools/electron/update.py
+++ b/pkgs/development/tools/electron/update.py
@@ -19,6 +19,8 @@ from codecs import iterdecode
 from datetime import datetime
 from urllib.request import urlopen
 
+os.chdir(os.path.dirname(__file__))
+
 depot_tools_checkout = tempfile.TemporaryDirectory()
 subprocess.check_call([
     "nix-prefetch-git",
