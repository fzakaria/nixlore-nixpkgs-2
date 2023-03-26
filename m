From: "Felix Singer" <felix.singer@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] redmine: Add sqlite gem
Date: Sun, 26 Mar 2023 19:41:05 +0000
Message-ID: <223290.patch.f8ed5e3cc88e@nixpkgs.nixlore.dev>
In-Reply-To: <223290@nixpkgs.nixlore.dev>
References: <223290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223290/commits/f8ed5e3cc88e1ec07837e9acc257c519d9777883
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felix.singer@secunet.com>
---
 .../version-management/redmine/Gemfile         |  1 +
 .../version-management/redmine/Gemfile.lock    |  2 ++
 .../version-management/redmine/gemset.nix      | 18 ++++++++++++++++++
 3 files changed, 21 insertions(+)

diff --git a/pkgs/applications/version-management/redmine/Gemfile b/pkgs/applications/version-management/redmine/Gemfile
index 46499b7d5953..09c01ce69a3d 100644
--- a/pkgs/applications/version-management/redmine/Gemfile
+++ b/pkgs/applications/version-management/redmine/Gemfile
@@ -58,6 +58,7 @@ end
 # Include database gems for the database adapters NixOS supports
 gem "mysql2", "~> 0.5.0", :platforms => [:mri, :mingw, :x64_mingw]
 gem "pg", "~> 1.2.2", :platforms => [:mri, :mingw, :x64_mingw]
+gem "sqlite3", "~> 1.4.0", :platforms => [:mri, :mingw, :x64_mingw]
 
 group :development do
   gem "yard"
diff --git a/pkgs/applications/version-management/redmine/Gemfile.lock b/pkgs/applications/version-management/redmine/Gemfile.lock
index 949742e91b7d..5566aad18fb0 100644
--- a/pkgs/applications/version-management/redmine/Gemfile.lock
+++ b/pkgs/applications/version-management/redmine/Gemfile.lock
@@ -190,6 +190,7 @@ GEM
       actionpack (>= 5.2)
       activesupport (>= 5.2)
       sprockets (>= 3.0.0)
+    sqlite3 (1.4.4)
     thor (1.2.1)
     thread_safe (0.3.6)
     tzinfo (1.2.11)
@@ -246,6 +247,7 @@ DEPENDENCIES
   rubyzip (~> 2.3.0)
   selenium-webdriver (~> 3.142.7)
   simplecov (~> 0.18.5)
+  sqlite3 (~> 1.4.0)
   tzinfo-data
   webdrivers (~> 4.4)
   yard
diff --git a/pkgs/applications/version-management/redmine/gemset.nix b/pkgs/applications/version-management/redmine/gemset.nix
index 1f15616d876f..2655c70ce3fa 100644
--- a/pkgs/applications/version-management/redmine/gemset.nix
+++ b/pkgs/applications/version-management/redmine/gemset.nix
@@ -845,6 +845,24 @@
     };
     version = "3.4.2";
   };
+  sqlite3 = {
+    groups = ["default"];
+    platforms = [{
+      engine = "maglev";
+    } {
+      engine = "mingw";
+    } {
+      engine = "mingw";
+    } {
+      engine = "ruby";
+    }];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1z1wa639c278bsipczn6kv8b13fj85pi8gk7x462chqx6k0wm0ax";
+      type = "gem";
+    };
+    version = "1.4.4";
+  };
   thor = {
     groups = ["default"];
     platforms = [];
