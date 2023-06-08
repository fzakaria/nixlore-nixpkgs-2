From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wiki-js: drop node version check
Date: Thu, 08 Jun 2023 14:05:36 +0000
Message-ID: <236661.patch.36b5386a09b9@nixpkgs.nixlore.dev>
In-Reply-To: <236661@nixpkgs.nixlore.dev>
References: <236661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236661/commits/36b5386a09b923f0de0b5d7efebffb7c797f1fb6
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We implemented v18 support, so this is not needed.

(cherry picked from commit 93c3b2e75ae9892ff9420a868575a85a0a190271)
---
 pkgs/servers/web-apps/wiki-js/default.nix     |  1 +
 .../web-apps/wiki-js/drop-node-check.patch    | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/servers/web-apps/wiki-js/drop-node-check.patch

diff --git a/pkgs/servers/web-apps/wiki-js/default.nix b/pkgs/servers/web-apps/wiki-js/default.nix
index 374c270689c1..20fa13d1739f 100644
--- a/pkgs/servers/web-apps/wiki-js/default.nix
+++ b/pkgs/servers/web-apps/wiki-js/default.nix
@@ -29,6 +29,7 @@ stdenv.mkDerivation rec {
   # [1] https://github.com/requarks/wiki/discussions/6388
   # [2] https://nodejs.org/en/blog/release/v17.0.0
   # [3] https://nodejs.org/en/blog/release/v18.0.0
+  patches = [ ./drop-node-check.patch ];
   nativeBuildInputs = [ jq moreutils ];
   postPatch = ''
     # Dirty hack to implement nodejs-18 support.
diff --git a/pkgs/servers/web-apps/wiki-js/drop-node-check.patch b/pkgs/servers/web-apps/wiki-js/drop-node-check.patch
new file mode 100644
index 000000000000..227649ba10d2
--- /dev/null
+++ b/pkgs/servers/web-apps/wiki-js/drop-node-check.patch
@@ -0,0 +1,19 @@
+diff --git a/server/index.js b/server/index.js
+index 7cdb4f80..161ebeb7 100644
+--- a/server/index.js
++++ b/server/index.js
+@@ -8,14 +8,6 @@ const { nanoid } = require('nanoid')
+ const { DateTime } = require('luxon')
+ const { gte } = require('semver')
+ 
+-// ----------------------------------------
+-// Check Node.js version
+-// ----------------------------------------
+-if (gte(process.version, '18.0.0')) {
+-  console.error('You\'re using an unsupported Node.js version. Please read the requirements.')
+-  process.exit(1)
+-}
+-
+ // ----------------------------------------
+ // Init WIKI instance
+ // ----------------------------------------
