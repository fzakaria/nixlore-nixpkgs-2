From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mastodon: update ruby version
Date: Wed, 27 Apr 2022 16:06:46 +0000
Message-ID: <170644.patch.68570846a711@nixpkgs.nixlore.dev>
In-Reply-To: <170644@nixpkgs.nixlore.dev>
References: <170644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170644/commits/68570846a711b4759540aea1c0b4a962ed69e862
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mastodon/gemset.nix         |  4 ++--
 pkgs/servers/mastodon/ruby_version.patch | 20 ++++++++++++++++++++
 pkgs/servers/mastodon/source.nix         |  2 +-
 3 files changed, 23 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/servers/mastodon/ruby_version.patch

diff --git a/pkgs/servers/mastodon/gemset.nix b/pkgs/servers/mastodon/gemset.nix
index 0b841c325db0..99ee646fa623 100644
--- a/pkgs/servers/mastodon/gemset.nix
+++ b/pkgs/servers/mastodon/gemset.nix
@@ -1899,10 +1899,10 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "0zaghgvva2q4jqbachg8jvpwgbg3w1jqr0d00m8rqciqznjgsw3c";
+      sha256 = "sha256-7aTXtJu/3a07bKnN+yMwLuxs9zwugIttWwzJFh98DnY=";
       type = "gem";
     };
-    version = "3.1.1.0";
+    version = "3.1.2.0";
   };
   parslet = {
     groups = ["default"];
diff --git a/pkgs/servers/mastodon/ruby_version.patch b/pkgs/servers/mastodon/ruby_version.patch
new file mode 100644
index 000000000000..7f20745fa488
--- /dev/null
+++ b/pkgs/servers/mastodon/ruby_version.patch
@@ -0,0 +1,20 @@
+diff --git a/.ruby-version b/.ruby-version
+index 75a22a26ac4a..b0f2dcb32fc2 100644
+--- a/.ruby-version
++++ b/.ruby-version
+@@ -1 +1 @@
+-3.0.3
++3.0.4
+diff --git a/Gemfile.lock b/Gemfile.lock
+index 08f137dd0152..bb79948ec4c7 100644
+--- a/Gemfile.lock
++++ b/Gemfile.lock
+@@ -442,7 +442,7 @@ GEM
+     orm_adapter (0.5.0)
+     ox (2.14.11)
+     parallel (1.22.1)
+-    parser (3.1.1.0)
++    parser (3.1.2.0)
+       ast (~> 2.4.1)
+     parslet (2.0.0)
+     pastel (0.8.0)
diff --git a/pkgs/servers/mastodon/source.nix b/pkgs/servers/mastodon/source.nix
index aa915395e31d..d329fd0b6f15 100644
--- a/pkgs/servers/mastodon/source.nix
+++ b/pkgs/servers/mastodon/source.nix
@@ -7,5 +7,5 @@
   };
 in applyPatches {
   inherit src;
-  patches = [];
+  patches = [ ./ruby_version.patch ];
 }
