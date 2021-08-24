From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] bcat: remove
Date: Tue, 24 Aug 2021 00:16:14 +0000
Message-ID: <135489.patch.f5ceb265c354@nixpkgs.nixlore.dev>
In-Reply-To: <135489@nixpkgs.nixlore.dev>
References: <135489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135489/commits/f5ceb265c3549f9fb65a4a7b0906959610e4385f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream is dead: https://github.com/rtomayko/bcat
---
 pkgs/tools/text/bcat/Gemfile      |  2 --
 pkgs/tools/text/bcat/Gemfile.lock | 15 ---------------
 pkgs/tools/text/bcat/default.nix  | 17 -----------------
 pkgs/tools/text/bcat/gemset.nix   | 23 -----------------------
 pkgs/top-level/aliases.nix        |  1 +
 pkgs/top-level/all-packages.nix   |  2 --
 6 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/tools/text/bcat/Gemfile
 delete mode 100644 pkgs/tools/text/bcat/Gemfile.lock
 delete mode 100644 pkgs/tools/text/bcat/default.nix
 delete mode 100644 pkgs/tools/text/bcat/gemset.nix

diff --git a/pkgs/tools/text/bcat/Gemfile b/pkgs/tools/text/bcat/Gemfile
deleted file mode 100644
index a25a2e890978..000000000000
--- a/pkgs/tools/text/bcat/Gemfile
+++ /dev/null
@@ -1,2 +0,0 @@
-source 'https://rubygems.org'
-gem 'bcat'
diff --git a/pkgs/tools/text/bcat/Gemfile.lock b/pkgs/tools/text/bcat/Gemfile.lock
deleted file mode 100644
index cbff494fe867..000000000000
--- a/pkgs/tools/text/bcat/Gemfile.lock
+++ /dev/null
@@ -1,15 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    bcat (0.6.2)
-      rack (~> 1.0)
-    rack (1.6.11)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  bcat
-
-BUNDLED WITH
-   2.1.4
diff --git a/pkgs/tools/text/bcat/default.nix b/pkgs/tools/text/bcat/default.nix
deleted file mode 100644
index dffd58de44fe..000000000000
--- a/pkgs/tools/text/bcat/default.nix
+++ /dev/null
@@ -1,17 +0,0 @@
-{ lib, bundlerApp, bundlerUpdateScript }:
-
-bundlerApp {
-  pname = "bcat";
-  gemdir = ./.;
-  exes = [ "bcat" "btee" "a2h" ];
-
-  passthru.updateScript = bundlerUpdateScript "bcat";
-
-  meta = with lib; {
-    description = "Pipe to browser utility";
-    homepage    = "http://rtomayko.github.com/bcat/";
-    license     = licenses.mit;
-    maintainers = with maintainers; [ jraygauthier nicknovitski ];
-    platforms   = platforms.unix;
-  };
-}
diff --git a/pkgs/tools/text/bcat/gemset.nix b/pkgs/tools/text/bcat/gemset.nix
deleted file mode 100644
index 9471ffae8ddb..000000000000
--- a/pkgs/tools/text/bcat/gemset.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  bcat = {
-    dependencies = ["rack"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "0w2wwlngcs7f4lmvifixrb89bjkw2lx8z0nn72w360hz394ic651";
-      type = "gem";
-    };
-    version = "0.6.2";
-  };
-  rack = {
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "1g9926ln2lw12lfxm4ylq1h6nl0rafl10za3xvjzc87qvnqic87f";
-      type = "gem";
-    };
-    version = "1.6.11";
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 747cc81632df..c6159dbb9fe6 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -69,6 +69,7 @@ mapAliases ({
   batti = throw "batti has been removed from nixpkgs, as it was unmaintained"; # added 2019-12-10
   bazaar = throw "bazaar has been deprecated by breezy."; # added 2020-04-19
   bazaarTools = throw "bazaar has been deprecated by breezy."; # added 2020-04-19
+  bcat = throw "bcat has been removed because upstream is dead"; # added 2021-08-22
   beegfs = throw "beegfs has been removed."; # added 2019-11-24
   bluezFull = bluez; # Added 2019-12-03
   bpftool = bpftools; # Added 2021-05-03
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2d4e56c17cf5..f159f39f96c5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1920,8 +1920,6 @@ with pkgs;
 
   bdf2sfd = callPackage ../tools/misc/bdf2sfd { };
 
-  bcat = callPackage ../tools/text/bcat {};
-
   bcache-tools = callPackage ../tools/filesystems/bcache-tools { };
 
   bchunk = callPackage ../tools/cd-dvd/bchunk { };
