From: "Jamie McClymont" <jamie@kwiius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/test-driver: re-introduce .nested
Date: Wed, 23 Sep 2020 12:17:27 +0000
Message-ID: <98562.patch.efc8d7fb1cd5@nixpkgs.nixlore.dev>
In-Reply-To: <98562@nixpkgs.nixlore.dev>
References: <98562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98562/commits/efc8d7fb1cd5293538c1d0029294968aeae5643f
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/test-driver/test-driver.py | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index b76fc25671c2..a4bd0c7fc682 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -336,6 +336,14 @@ class Machine:
     def log(self, message: str) -> None:
         self.logger.info(message)
 
+    @contextmanager
+    def nested(self, message: str) -> Iterator[None]:
+        self.logger.info(message)
+        tic = time.time()
+        yield
+        toc = time.time()
+        self.logger.info("({:.2f}s)".format(toc - tic))
+
     def execute(self, command: str) -> Tuple[int, str]:
         self.connect()
 
