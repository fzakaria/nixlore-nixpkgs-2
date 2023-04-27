From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taskjuggler: remove old/unused 3.x files
Date: Thu, 27 Apr 2023 15:41:50 +0000
Message-ID: <228555.patch.bd466f9ac0ee@nixpkgs.nixlore.dev>
In-Reply-To: <228555@nixpkgs.nixlore.dev>
References: <228555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228555/commits/bd466f9ac0ee18776cd5b8181b564fc6b63aae46
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow we have an old and unused taskjuggler-3.5.0 expr. Remove it.
---
 .../applications/misc/taskjuggler/3.x/Gemfile |  2 -
 .../misc/taskjuggler/3.x/Gemfile.lock         | 21 ---------
 .../misc/taskjuggler/3.x/default.nix          | 15 ------
 .../misc/taskjuggler/3.x/gemset.nix           | 47 -------------------
 4 files changed, 85 deletions(-)
 delete mode 100644 pkgs/applications/misc/taskjuggler/3.x/Gemfile
 delete mode 100644 pkgs/applications/misc/taskjuggler/3.x/Gemfile.lock
 delete mode 100644 pkgs/applications/misc/taskjuggler/3.x/default.nix
 delete mode 100644 pkgs/applications/misc/taskjuggler/3.x/gemset.nix

diff --git a/pkgs/applications/misc/taskjuggler/3.x/Gemfile b/pkgs/applications/misc/taskjuggler/3.x/Gemfile
deleted file mode 100644
index 77cbaeeed793..000000000000
--- a/pkgs/applications/misc/taskjuggler/3.x/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'http://rubygems.org'
-gem 'taskjuggler'
diff --git a/pkgs/applications/misc/taskjuggler/3.x/Gemfile.lock b/pkgs/applications/misc/taskjuggler/3.x/Gemfile.lock
deleted file mode 100644
index 8831993117d2..000000000000
--- a/pkgs/applications/misc/taskjuggler/3.x/Gemfile.lock
+++ /dev/null
@@ -1,21 +0,0 @@
-GEM
-  remote: http://rubygems.org/
-  specs:
-    mail (2.6.3)
-      mime-types (>= 1.16, < 3)
-    mime-types (2.6.1)
-    taskjuggler (3.5.0)
-      mail (>= 2.4.3)
-      term-ansicolor (>= 1.0.7)
-    term-ansicolor (1.3.2)
-      tins (~> 1.0)
-    tins (1.6.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  taskjuggler
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/applications/misc/taskjuggler/3.x/default.nix b/pkgs/applications/misc/taskjuggler/3.x/default.nix
deleted file mode 100644
index d3a8e26a4d82..000000000000
--- a/pkgs/applications/misc/taskjuggler/3.x/default.nix
+++ /dev/null
@@ -1,15 +0,0 @@
-{ lib, bundlerEnv, ruby }:
-
-bundlerEnv {
-  name = "taskjuggler-3.5.0";
-
-  inherit ruby;
-  gemdir = ./.;
-
-  meta = {
-    description = "A modern and powerful project management tool";
-    homepage    = "https://taskjuggler.org/";
-    license     = lib.licenses.gpl2;
-    platforms   = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/applications/misc/taskjuggler/3.x/gemset.nix b/pkgs/applications/misc/taskjuggler/3.x/gemset.nix
deleted file mode 100644
index deeeac106943..000000000000
--- a/pkgs/applications/misc/taskjuggler/3.x/gemset.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  mail = {
-    version = "2.6.3";
-    source = {
-      type = "gem";
-      sha256 = "1nbg60h3cpnys45h7zydxwrl200p7ksvmrbxnwwbpaaf9vnf3znp";
-    };
-    dependencies = [
-      "mime-types"
-    ];
-  };
-  mime-types = {
-    version = "2.6.1";
-    source = {
-      type = "gem";
-      sha256 = "1vnrvf245ijfyxzjbj9dr6i1hkjbyrh4yj88865wv9bs75axc5jv";
-    };
-  };
-  taskjuggler = {
-    version = "3.5.0";
-    source = {
-      type = "gem";
-      sha256 = "0r84rlc7a6w7p9nc9mgycbs5h0hq0kzscjq7zj3296xyf0afiwj2";
-    };
-    dependencies = [
-      "mail"
-      "term-ansicolor"
-    ];
-  };
-  term-ansicolor = {
-    version = "1.3.2";
-    source = {
-      type = "gem";
-      sha256 = "0ydbbyjmk5p7fsi55ffnkq79jnfqx65c3nj8d9rpgl6sw85ahyys";
-    };
-    dependencies = [
-      "tins"
-    ];
-  };
-  tins = {
-    version = "1.6.0";
-    source = {
-      type = "gem";
-      sha256 = "02qarvy17nbwvslfgqam8y6y7479cwmb1a6di9z18hzka4cf90hz";
-    };
-  };
-}
