From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/test-driver: resolve out_path so we get an absolute path
Date: Fri, 07 Jan 2022 16:48:14 +0000
Message-ID: <153866.patch.44032dd39c5b@nixpkgs.nixlore.dev>
In-Reply-To: <153866@nixpkgs.nixlore.dev>
References: <153866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153866/commits/44032dd39c5bf678a9786aeceec1a5710a98e348
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test_driver/machine.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
index 2e208ab4ac06..5b17cf926b5a 100644
--- a/nixos/lib/test-driver/test_driver/machine.py
+++ b/nixos/lib/test-driver/test_driver/machine.py
@@ -342,7 +342,7 @@ class Machine:
         self.callbacks = callbacks if callbacks is not None else []
 
         if out_dir is None:
-            out_dir = Path(".")
+            out_dir = Path(".").resolve()
         self.out_dir = out_dir
 
         # set up directories
