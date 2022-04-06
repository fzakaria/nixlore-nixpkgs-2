From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lib.isStorePath: Test result is false for storeDir
Date: Wed, 06 Apr 2022 08:02:06 +0000
Message-ID: <167493.patch.fd63b6e00e4c@nixpkgs.nixlore.dev>
In-Reply-To: <167493@nixpkgs.nixlore.dev>
References: <167493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167493/commits/fd63b6e00e4c5bfdac956282544b681d07526bc6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/misc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index fcd5625eadfc..6ca9985493a8 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -235,6 +235,7 @@ runTests {
           list = isStorePath [];
           int = isStorePath 42;
         };
+        storeDir = isStorePath builtins.storeDir;
       };
     expected = {
       storePath = true;
@@ -248,6 +249,7 @@ runTests {
         list = false;
         int = false;
       };
+      storeDir = false;
     };
   };
 
