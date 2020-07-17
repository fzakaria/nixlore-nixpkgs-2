From: "chessai" <chessai1996@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] add packageJSON locally too, to avoid IFD
Date: Fri, 17 Jul 2020 02:39:11 +0000
Message-ID: <93321.patch.ba32ac13b0dc@nixpkgs.nixlore.dev>
In-Reply-To: <93321@nixpkgs.nixlore.dev>
References: <93321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93321/commits/ba32ac13b0dc25461c44329294a0b94ea9168e20
X-GitHub-Login: chessai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/graphics/puppeteer-cli/default.nix  |  1 +
 pkgs/tools/graphics/puppeteer-cli/package.json | 18 ++++++++++++++++++
 2 files changed, 19 insertions(+)
 create mode 100644 pkgs/tools/graphics/puppeteer-cli/package.json

diff --git a/pkgs/tools/graphics/puppeteer-cli/default.nix b/pkgs/tools/graphics/puppeteer-cli/default.nix
index 9b3d38ae8d2e..c01ee232fa7b 100644
--- a/pkgs/tools/graphics/puppeteer-cli/default.nix
+++ b/pkgs/tools/graphics/puppeteer-cli/default.nix
@@ -10,6 +10,7 @@ mkYarnPackage rec {
     rev = "v${version}";
     sha256 = "0xrb8r4qc9ds7wmfd30nslnkqylxqfwr4gqf7b30v651sjyds29x";
   };
+  packageJSON = ./package.json;
   yarnLock = ./yarn.lock;
   yarnNix = ./yarn.nix;
   nativeBuildInputs = [ makeWrapper ];
diff --git a/pkgs/tools/graphics/puppeteer-cli/package.json b/pkgs/tools/graphics/puppeteer-cli/package.json
new file mode 100644
index 000000000000..993d5122bbb7
--- /dev/null
+++ b/pkgs/tools/graphics/puppeteer-cli/package.json
@@ -0,0 +1,18 @@
+{
+  "name": "puppeteer-cli",
+  "version": "1.5.1",
+  "description": "A command-line wrapper for generating PDF prints and PNG screenshots with Puppeteer. Aims to be a easy replacement for the deprecated wkhtmltopdf.",
+  "bin": {
+    "puppeteer": "./index.js"
+  },
+  "author": "Chris Alfano <chris@jarv.us>",
+  "license": "MIT",
+  "repository": "JarvusInnovations/puppeteer-cli",
+  "dependencies": {
+    "file-url": "^3.0.0",
+    "is-url": "^1.2.4",
+    "puppeteer": "^2.0.0",
+    "url-parse": "^1.4.7",
+    "yargs": "^13.3.0"
+  }
+}
