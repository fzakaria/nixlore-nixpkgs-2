From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] addressing reviews
Date: Sun, 11 Apr 2021 19:03:46 +0000
Message-ID: <119182.patch.bb72b1c9e600@nixpkgs.nixlore.dev>
In-Reply-To: <119182@nixpkgs.nixlore.dev>
References: <119182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119182/commits/bb72b1c9e600b61878d8b3f1a20459affb798c2c
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/scripts/pluginupdate.py | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/maintainers/scripts/pluginupdate.py b/maintainers/scripts/pluginupdate.py
index 4b68b41c8949..e7a183952b08 100644
--- a/maintainers/scripts/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate.py
@@ -461,9 +461,8 @@ def parse_args(editor: Editor):
         help="Number of concurrent processes to spawn.",
     )
     parser.add_argument(
-        "--no-commit", "-n", action="store_false", default=True,
-        dest="autocommit",
-        help="Wether to autocommit"
+        "--no-commit", "-n", action="store_true", default=False,
+        help="Whether to autocommit changes"
     )
     return parser.parse_args()
 
@@ -510,12 +509,14 @@ def update_plugins(editor: Editor):
     redirects = update()
     rewrite_input(args.input_file, editor.deprecated, redirects)
 
-    if args.autocommit:
+    autocommit = not args.no_commit
+
+    if autocommit:
         commit(nixpkgs_repo, f"{editor.name}Plugins: update", [args.outfile])
 
     if redirects:
         update()
-        if args.autocommit:
+        if autocommit:
             commit(
                 nixpkgs_repo,
                 f"{editor.name}Plugins: resolve github repository redirects",
@@ -526,7 +527,7 @@ def update_plugins(editor: Editor):
         rewrite_input(args.input_file, editor.deprecated, append=(plugin_line + "\n",))
         update()
         plugin = fetch_plugin_from_pluginline(plugin_line)
-        if args.autocommit:
+        if autocommit:
             commit(
                 nixpkgs_repo,
                 "{editor}Plugins.{name}: init at {version}".format(
