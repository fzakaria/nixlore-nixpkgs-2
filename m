From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] netlify-cli: Add test
Date: Fri, 15 Oct 2021 19:56:51 +0000
Message-ID: <141799.patch.d4da59708c00@nixpkgs.nixlore.dev>
In-Reply-To: <141799@nixpkgs.nixlore.dev>
References: <141799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141799/commits/d4da59708c003ae40cc50d619952b3d58a267f20
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/netlify-cli/default.nix |  3 +-
 pkgs/development/web/netlify-cli/test.nix    | 37 ++++++++++++++++++++
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/web/netlify-cli/test.nix

diff --git a/pkgs/development/web/netlify-cli/default.nix b/pkgs/development/web/netlify-cli/default.nix
index 8b991faf07d4..f16cce4c1511 100644
--- a/pkgs/development/web/netlify-cli/default.nix
+++ b/pkgs/development/web/netlify-cli/default.nix
@@ -1,4 +1,4 @@
-{ pkgs, lib, fetchFromGitHub }:
+{ callPackage, fetchFromGitHub, lib, pkgs }:
 let
   nodePackages = import ./composition.nix { inherit pkgs; };
 in
@@ -9,5 +9,6 @@ in
     src = fetchFromGitHub (builtins.fromJSON (builtins.readFile ./netlify-cli.json));
     bypassCache = true;
     reconstructLock = true;
+    passthru.tests.test = callPackage ./test.nix { };
     meta.maintainers = with lib.maintainers; [ roberth ];
   }
diff --git a/pkgs/development/web/netlify-cli/test.nix b/pkgs/development/web/netlify-cli/test.nix
new file mode 100644
index 000000000000..22e97e332189
--- /dev/null
+++ b/pkgs/development/web/netlify-cli/test.nix
@@ -0,0 +1,37 @@
+{
+  curl,
+  netlify-cli,
+  runCommand,
+}:
+
+runCommand "netlify-cli-test" {
+  nativeBuildInputs = [
+    netlify-cli
+    curl
+  ];
+  meta.timeout = 600;
+} ''
+  mkdir home
+  export HOME=$PWD/home
+
+  # Create a simple site
+  echo '<h1>hi</h1>' >index.html
+  echo '/with-redirect /' >_redirects
+
+  # Start a local server and wait for it to respond
+  netlify dev --offline --port 8888 2>&1 | tee log &
+  sleep 0.1 || true
+  for (( i=0; i<300; i++ )); do
+    if grep --ignore-case 'Server now ready' <log; then
+      break
+    else
+      sleep 1
+    fi
+  done
+
+  # Test the local server
+  curl -L http://localhost:8888/with-redirect | grep '<h1>hi</h1>'
+
+  # Success
+  touch $out
+''
