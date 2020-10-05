From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby_3_0: init at 3.0.0-preview1
Date: Mon, 05 Oct 2020 05:04:29 +0000
Message-ID: <99609.patch.da62136214f0@nixpkgs.nixlore.dev>
In-Reply-To: <99609@nixpkgs.nixlore.dev>
References: <99609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99609/commits/da62136214f0a6d78917945a98a492a045535c6a
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.ruby-lang.org/en/news/2020/09/25/ruby-3-0-0-preview1-released/
---
 pkgs/development/interpreters/ruby/default.nix   | 14 ++++++++++++++
 pkgs/development/interpreters/ruby/patchsets.nix |  2 ++
 pkgs/top-level/all-packages.nix                  |  3 ++-
 3 files changed, 18 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 02d0f02c3495..7154a5aedd9c 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -27,6 +27,7 @@ let
     ver = version;
     tag = ver.gitTag;
     atLeast27 = lib.versionAtLeast ver.majMin "2.7";
+    atLeast30 = lib.versionAtLeast ver.majMin "3.0";
     baseruby = self.override {
       useRailsExpress = false;
       docSupport = false;
@@ -133,6 +134,11 @@ let
           configureFlagsArray+=("--with-ridir=$devdoc/share/ri")
         '';
 
+        NIX_CFLAGS_COMPILE =
+          if atLeast30 && stdenv.cc.isClang
+          then "-Wno-error=implicit-function-declaration"
+          else null;
+
         # fails with "16993 tests, 2229489 assertions, 105 failures, 14 errors, 89 skips"
         # mostly TZ- and patch-related tests
         # TZ- failures are caused by nix sandboxing, I didn't investigate others
@@ -246,4 +252,12 @@ in {
       git = "0kbgznf1yprfp9645k31ra5f4757b7fichzi0hdg6nxkj90853s0";
     };
   };
+
+  ruby_3_0 = generic {
+    version = rubyVersion "3" "0" "0" "preview1";
+    sha256 = {
+      src = "019i4n2mgvnv088zlzbbsyrfbfz943m4a8adn9qaihky9r9xg2yf";
+      git = "04cm1c9am7955rxg9vb1qrqz9i38y4h93ad9acflia0c7k037sif";
+    };
+  };
 }
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
index 69f224641849..ee8ac552271f 100644
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ b/pkgs/development/interpreters/ruby/patchsets.nix
@@ -16,4 +16,6 @@
     "${patchSet}/patches/ruby/2.7/head/railsexpress/02-improve-gc-stats.patch"
     "${patchSet}/patches/ruby/2.7/head/railsexpress/03-more-detailed-stacktrace.patch"
   ];
+  "3.0.0" = ops useRailsExpress [ # no patches yet (2020-10-04)
+  ];
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60f13ff9ec37..12288f8754bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10328,7 +10328,8 @@ in
   })
     ruby_2_5
     ruby_2_6
-    ruby_2_7;
+    ruby_2_7
+    ruby_3_0;
 
   rubyMinimal = ruby.override {
     # gem support is minimal overhead
