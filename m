From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lib/tests/misc.nix: Run on ofborg (release.nix)
Date: Wed, 06 Apr 2022 08:02:07 +0000
Message-ID: <167493.patch.2876efddd644@nixpkgs.nixlore.dev>
In-Reply-To: <167493@nixpkgs.nixlore.dev>
References: <167493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167493/commits/2876efddd6445a2f7a374d99d5f51582b58b69a6
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/tests/release.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/lib/tests/release.nix b/lib/tests/release.nix
index 815841e0a8f3..1c13a9e56b16 100644
--- a/lib/tests/release.nix
+++ b/lib/tests/release.nix
@@ -36,5 +36,13 @@ pkgs.runCommand "nixpkgs-lib-tests" {
     echo "Running lib/tests/sources.sh"
     TEST_LIB=$PWD/lib bash lib/tests/sources.sh
 
+    echo "Running lib/tests/misc.nix"
+    nix-instantiate --show-trace --eval --strict lib/tests/misc.nix >misc-out
+    if ! cmp <(echo "[ ]") misc-out; then
+      echo "lib/tests/misc.nix failed:"
+      cat misc-out
+      exit 1
+    fi
+
     touch $out
 ''
