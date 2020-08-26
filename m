From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/95] nixos/test-driver: re-introduce log()
Date: Wed, 26 Aug 2020 21:16:56 +0000
Message-ID: <96404.patch.87214dbd10be@nixpkgs.nixlore.dev>
In-Reply-To: <96404@nixpkgs.nixlore.dev>
References: <96404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96404/commits/87214dbd10bea1877b6146520002c22b63c268b9
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Appearantly this is used in tests
---
 nixos/lib/test-driver/test-driver.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/lib/test-driver/test-driver.py b/nixos/lib/test-driver/test-driver.py
index a39bcd1dd300..99c6eb06de3c 100644
--- a/nixos/lib/test-driver/test-driver.py
+++ b/nixos/lib/test-driver/test-driver.py
@@ -320,6 +320,9 @@ class Machine:
                 + "'{}' but it is in state ‘{}’".format(require_state, state)
             )
 
+    def log(self, message: str) -> None:
+        self.logger.info(message)
+
     def execute(self, command: str) -> Tuple[int, str]:
         self.connect()
 
