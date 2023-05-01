From: "Ernest Rekel" <ernest.rekel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] revert dependencies
Date: Mon, 01 May 2023 08:57:38 +0000
Message-ID: <229257.patch.a6257a3e4f9b@nixpkgs.nixlore.dev>
In-Reply-To: <229257@nixpkgs.nixlore.dev>
References: <229257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229257/commits/a6257a3e4f9b61dbe5b13dd8e35c83afc75d838d
X-GitHub-Login: ernestre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../markdown-preview-nvim/package.json        | 42 +++----------------
 1 file changed, 5 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json b/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
index 4dba5c951f6f..08492f7fcd98 100644
--- a/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
+++ b/pkgs/applications/editors/vim/plugins/markdown-preview-nvim/package.json
@@ -1,48 +1,16 @@
 {
   "name": "markdown-preview",
-  "version": "0.0.10",
+  "version": "0.0.1",
   "description": "markdown preview plugin for (neo)vim",
-  "bin": "./app/server.js",
+  "bin": "./index.js",
   "repository": "https://github.com/iamcco/markdown-preview.nvim.git",
   "author": "年糕小豆汤 <ooiss@qq.com>",
   "license": "MIT",
   "private": true,
-  "scripts": {
-    "watch": "tsc -w -p ./",
-    "build-app": "cd app && rm -rf ./.next && next build && next export",
-    "build-lib": "tsc -p ./",
-    "build": "tsc -p ./ && cd app && rm -rf ./.next && next build && next export && yarn && pkg --targets node16-linux-x64,node16-macos-x64,node16-win-x64 --out-path ./bin . && rm -rf ./node_modules ./.next"
-  },
   "dependencies": {
+    "log4js": "6.4.0",
     "@chemzqm/neovim": "^5.7.9",
-    "chart.js": "^2.7.3",
-    "highlight.js": "^10.4.1",
-    "log4js": "^6.4.0",
-    "markdown-it": "^12.3.2",
-    "markdown-it-anchor": "^5.2.4",
-    "markdown-it-deflist": "^2.0.3",
-    "markdown-it-emoji": "^1.4.0",
-    "markdown-it-footnote": "^3.0.1",
-    "markdown-it-task-lists": "^2.1.1",
-    "markdown-it-toc-done-right": "^4.0.1",
-    "md-it-meta": "^0.0.2",
-    "msgpack-lite": "^0.1.26",
-    "next": "^7.0.2",
-    "next-routes": "^1.4.2",
-    "plantuml-encoder": "^1.4.0",
-    "react": "^16.5.2",
-    "react-dom": "^16.5.2",
-    "socket.io": "^2.1.1",
-    "socket.io-client": "^2.1.1"
-  },
-  "devDependencies": {
-    "@types/node": "16",
-    "pkg": "^5.6.0",
-    "prettier": "^2.6.2",
-    "tslint": "^6.1.3",
-    "tslint-config-prettier": "^1.18.0",
-    "tslint-plugin-prettier": "^2.3.0",
-    "typescript": "^4.6.4",
-    "yuuko-tsconfig": "^1.0.0"
+    "socket.io": "2.4.0",
+    "tslib": "1.9.3"
   }
 }
