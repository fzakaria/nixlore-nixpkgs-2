From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lib/path/tests: Use lib/tests/release.nix init code
Date: Mon, 31 Jul 2023 21:00:36 +0000
Message-ID: <246438.patch.1417b1cd0595@nixpkgs.nixlore.dev>
In-Reply-To: <246438@nixpkgs.nixlore.dev>
References: <246438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246438/commits/1417b1cd05957cab5b833f57b3d3a1d09dde1d93
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix the CI failure in dependent https://github.com/NixOS/nix/pull/8569

Ideally this should be a setup hook, but that proved non-trivial.
---
 lib/path/tests/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/lib/path/tests/default.nix b/lib/path/tests/default.nix
index 6b8e515f4330..50d40cdfa476 100644
--- a/lib/path/tests/default.nix
+++ b/lib/path/tests/default.nix
@@ -18,7 +18,14 @@ pkgs.runCommand "lib-path-tests" {
   ];
 } ''
   # Needed to make Nix evaluation work
-  export NIX_STATE_DIR=$(mktemp -d)
+  export TEST_ROOT=$(pwd)/test-tmp
+  export NIX_BUILD_HOOK=
+  export NIX_CONF_DIR=$TEST_ROOT/etc
+  export NIX_LOCALSTATE_DIR=$TEST_ROOT/var
+  export NIX_LOG_DIR=$TEST_ROOT/var/log/nix
+  export NIX_STATE_DIR=$TEST_ROOT/var/nix
+  export NIX_STORE_DIR=$TEST_ROOT/store
+  export PAGER=cat
 
   cp -r ${libpath} lib
   export TEST_LIB=$PWD/lib
