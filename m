From: "Jichao Ouyang" <oyanglulu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] buildBunModules: fix editorconfig check
Date: Sun, 19 Mar 2023 08:41:23 +0000
Message-ID: <221981.patch.0d80d817e6f3@nixpkgs.nixlore.dev>
In-Reply-To: <221981@nixpkgs.nixlore.dev>
References: <221981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221981/commits/0d80d817e6f358befcfb7d7bd8428d38c75fe031
X-GitHub-Login: jcouyang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .editorconfig                    | 2 +-
 pkgs/build-support/bun/readme.md | 2 +-
 pkgs/test/bun/package.json       | 2 +-
 pkgs/test/bun/readme.md          | 2 +-
 pkgs/test/bun/tsconfig.json      | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/.editorconfig b/.editorconfig
index c9711d519408..53a9972c6561 100644
--- a/.editorconfig
+++ b/.editorconfig
@@ -64,7 +64,7 @@ indent_size = unset
 trim_trailing_whitespace = true
 
 # binaries
-[*.nib]
+[*.{nib,lockb}]
 end_of_line = unset
 insert_final_newline = unset
 trim_trailing_whitespace = unset
diff --git a/pkgs/build-support/bun/readme.md b/pkgs/build-support/bun/readme.md
index 4a105048100e..8545af0accf4 100644
--- a/pkgs/build-support/bun/readme.md
+++ b/pkgs/build-support/bun/readme.md
@@ -1,6 +1,6 @@
 # Building a Bun project with nix
 
-[Here](../../test/bun/default.nix) is a very simple example of how to package a hono service in bun: 
+[Here](../../test/bun/default.nix) is a very simple example of how to package a hono service in bun:
 ```nix
 pkgs.buildBunModules {
   pname = "bun-hono-example";
diff --git a/pkgs/test/bun/package.json b/pkgs/test/bun/package.json
index fd40bf0ef24d..95286b74ff38 100644
--- a/pkgs/test/bun/package.json
+++ b/pkgs/test/bun/package.json
@@ -11,4 +11,4 @@
     "start": "bun run src/index.ts"
   },
   "module": "src/index.js"
-}
\ No newline at end of file
+}
diff --git a/pkgs/test/bun/readme.md b/pkgs/test/bun/readme.md
index 20b15e3eaa28..2f1a23f27099 100644
--- a/pkgs/test/bun/readme.md
+++ b/pkgs/test/bun/readme.md
@@ -18,4 +18,4 @@ Open http://localhost:3000 with your browser to see the result.
 
 ### For more information
 
-See <https://honojs.dev/>
\ No newline at end of file
+See <https://honojs.dev/>
diff --git a/pkgs/test/bun/tsconfig.json b/pkgs/test/bun/tsconfig.json
index a3d4e525d206..a640037c7603 100644
--- a/pkgs/test/bun/tsconfig.json
+++ b/pkgs/test/bun/tsconfig.json
@@ -7,4 +7,4 @@
       // "bun-types" is the important part
       "types": ["bun-types"]
     }
-  }
\ No newline at end of file
+}
