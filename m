From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] add Travis CI to the repo
Date: Sat, 20 Jun 2020 11:10:48 +0000
Message-ID: <91160.patch.83890749b29b@nixpkgs.nixlore.dev>
In-Reply-To: <91160@nixpkgs.nixlore.dev>
References: <91160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91160/commits/83890749b29b56bf294ba5f088b3c179e269e7a1
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .travis.yml        | 3 +++
 tests/eval-test.sh | 9 +++++----
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 .travis.yml

diff --git a/.travis.yml b/.travis.yml
new file mode 100644
index 000000000000..3471081b2121
--- /dev/null
+++ b/.travis.yml
@@ -0,0 +1,3 @@
+language: nix
+sudo: true # needed by the nix install
+script: ./tests/eval-test.sh
diff --git a/tests/eval-test.sh b/tests/eval-test.sh
index 00970b775636..5be91033b3ff 100755
--- a/tests/eval-test.sh
+++ b/tests/eval-test.sh
@@ -7,10 +7,11 @@ find=(find . -name default.nix)
 for profile in `${find[@]}`; do
     echo evaluating $profile >&2
 
-    nixos-rebuild \
-	-I nixos-config=tests/eval-test.nix \
-	-I nixos-hardware-profile=$profile \
-	dry-build
+    nix-build '<nixpkgs/nixos>' \
+        -I nixos-config=tests/eval-test.nix \
+        -I nixos-hardware-profile=$profile \
+        -A system \
+        --dry-run
 
     if [ $? -ne 0 ]; then
 	exit 1
