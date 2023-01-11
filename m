From: "Jon Roberts" <jon@emptyflask.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] WIP: add ruby-3.2
Date: Wed, 11 Jan 2023 20:26:33 +0000
Message-ID: <210252.patch.e93a4ccbba16@nixpkgs.nixlore.dev>
In-Reply-To: <210252@nixpkgs.nixlore.dev>
References: <210252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210252/commits/e93a4ccbba163f6226cd199c75dbbf85a15fc28c
X-GitHub-Login: emptyflask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/ruby/default.nix  |  8 +++++++-
 .../ruby/do-not-update-gems-baseruby-3-2.patch  | 17 +++++++++++++++++
 .../development/interpreters/ruby/patchsets.nix |  4 ++++
 .../interpreters/ruby/rvm-patchsets.nix         |  4 ++--
 pkgs/top-level/all-packages.nix                 |  4 +++-
 5 files changed, 33 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/interpreters/ruby/do-not-update-gems-baseruby-3-2.patch

diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 04ed31bbf3aa..eff9cdfb811f 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -96,7 +96,8 @@ let
             patchLevel = ver.patchLevel;
           }).${ver.majMinTiny}
           ++ op (lib.versionOlder ver.majMin "3.1") ./do-not-regenerate-revision.h.patch
-          ++ op (atLeast30 && useBaseRuby) ./do-not-update-gems-baseruby.patch
+          ++ op (lib.versionAtLeast ver.majMin "3.2" && useBaseRuby) ./do-not-update-gems-baseruby-3-2.patch
+          ++ op (lib.versionOlder ver.majMin "3.2" && atLeast30 && useBaseRuby) ./do-not-update-gems-baseruby.patch
           ++ ops (!atLeast30 && rubygemsSupport) [
             # We upgrade rubygems to a version that isn't compatible with the
             # ruby 2.7 installer. Backport the upstream fix.
@@ -274,4 +275,9 @@ in {
     version = rubyVersion "3" "1" "2" "";
     sha256 = "0gm84ipk6mrfw94852w5h7xxk2lqrxjbnlwb88svf0lz70933131";
   };
+
+  ruby_3_2 = generic {
+    version = rubyVersion "3" "2" "0" "";
+    sha256 = "sha256-2qp44TYLJ4P5je7OtnetkA86NsD/puK2sZCQvnerwnI=";
+  };
 }
diff --git a/pkgs/development/interpreters/ruby/do-not-update-gems-baseruby-3-2.patch b/pkgs/development/interpreters/ruby/do-not-update-gems-baseruby-3-2.patch
new file mode 100644
index 000000000000..fdb5fb24e98b
--- /dev/null
+++ b/pkgs/development/interpreters/ruby/do-not-update-gems-baseruby-3-2.patch
@@ -0,0 +1,17 @@
+ common.mk | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/common.mk b/common.mk
+index e89d12757d..4d07b28aa4 100644
+--- a/common.mk
++++ b/common.mk
+@@ -1374,8 +1374,7 @@ update-config_files: PHONY
+ 	    config.guess config.sub
+ 
+ refresh-gems: update-bundled_gems prepare-gems
+-prepare-gems: $(HAVE_BASERUBY:yes=update-gems) $(HAVE_BASERUBY:yes=extract-gems)
+-prepare-gems: $(DOT_WAIT) $(HAVE_BASERUBY:yes=outdate-bundled-gems)
++prepare-gems:
+ extract-gems: $(HAVE_BASERUBY:yes=update-gems)
+ 
+ update-gems$(gnumake:yes=-sequential): PHONY
diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
index bdc4cf3690fe..f45113e267db 100644
--- a/pkgs/development/interpreters/ruby/patchsets.nix
+++ b/pkgs/development/interpreters/ruby/patchsets.nix
@@ -17,4 +17,8 @@
     "${patchSet}/patches/ruby/3.1/head/railsexpress/01-improve-gc-stats.patch"
     "${patchSet}/patches/ruby/3.1/head/railsexpress/02-malloc-trim.patch"
   ];
+  "3.2.0" = ops useRailsExpress [
+    "${patchSet}/patches/ruby/3.2/head/railsexpress/01-improve-gc-stats.patch"
+    "${patchSet}/patches/ruby/3.2/head/railsexpress/02-malloc-trim-patch.patch"
+  ];
 }
diff --git a/pkgs/development/interpreters/ruby/rvm-patchsets.nix b/pkgs/development/interpreters/ruby/rvm-patchsets.nix
index 51c0a9a7dfb3..026888a369f9 100644
--- a/pkgs/development/interpreters/ruby/rvm-patchsets.nix
+++ b/pkgs/development/interpreters/ruby/rvm-patchsets.nix
@@ -3,6 +3,6 @@
 fetchFromGitHub {
   owner  = "skaes";
   repo   = "rvm-patchsets";
-  rev    = "a6429bb1a7fb9b5798c22f43338739a6c192b42d";
-  sha256 = "sha256-NpSa+uGQA1rfHNcLzPNTK65J+Wk9ZlzhHFePDA4uuo0=";
+  rev    = "e6574c54a34fe6e4d45aa1433872a22ddfe14cf3";
+  sha256 = "sha256-x2KvhgRVJ4Nc5v1j4DggKO1u3otG8HVMxhq4yuUKnds=";
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fbd50e7efe5..f00b642b1621 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16386,7 +16386,8 @@ with pkgs;
     mkRuby
     ruby_2_7
     ruby_3_0
-    ruby_3_1;
+    ruby_3_1
+    ruby_3_2;
 
   ruby = ruby_2_7;
   rubyPackages = rubyPackages_2_7;
@@ -16394,6 +16395,7 @@ with pkgs;
   rubyPackages_2_7 = recurseIntoAttrs ruby_2_7.gems;
   rubyPackages_3_0 = recurseIntoAttrs ruby_3_0.gems;
   rubyPackages_3_1 = recurseIntoAttrs ruby_3_1.gems;
+  rubyPackages_3_2 = recurseIntoAttrs ruby_3_2.gems;
 
   mruby = callPackage ../development/compilers/mruby { };
 
