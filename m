From: "Meghea Iulian" <iulian.meghea@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] redmine: add webrick gem dep
Date: Thu, 18 May 2023 12:03:58 +0000
Message-ID: <232607.patch.739e17c30668@nixpkgs.nixlore.dev>
In-Reply-To: <232607@nixpkgs.nixlore.dev>
References: <232607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232607/commits/739e17c306686cfd3a82ba901c5a0c19a1c97bfe
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/version-management/redmine/Gemfile   |  2 ++
 .../version-management/redmine/Gemfile.lock            |  4 ++++
 .../applications/version-management/redmine/gemset.nix | 10 ++++++++++
 3 files changed, 16 insertions(+)

diff --git a/pkgs/applications/version-management/redmine/Gemfile b/pkgs/applications/version-management/redmine/Gemfile
index 1b4ef45cbe12..7837acedcf3c 100644
--- a/pkgs/applications/version-management/redmine/Gemfile
+++ b/pkgs/applications/version-management/redmine/Gemfile
@@ -55,6 +55,8 @@ group :common_mark do
   gem 'deckar01-task_list', '2.3.2'
 end
 
+# webrick
+gem 'webrick'
 
 # Include database gems for the database adapters NixOS supports
 require 'erb'
diff --git a/pkgs/applications/version-management/redmine/Gemfile.lock b/pkgs/applications/version-management/redmine/Gemfile.lock
index 7697f8c58da9..46b22b9436db 100644
--- a/pkgs/applications/version-management/redmine/Gemfile.lock
+++ b/pkgs/applications/version-management/redmine/Gemfile.lock
@@ -134,6 +134,8 @@ GEM
     nokogiri (1.14.4)
       mini_portile2 (~> 2.8.0)
       racc (~> 1.4)
+    nokogiri (1.14.4-x86_64-linux)
+      racc (~> 1.4)
     parallel (1.23.0)
     parser (3.2.2.1)
       ast (~> 2.4.1)
@@ -247,6 +249,7 @@ GEM
       nokogiri (~> 1.6)
       rubyzip (>= 1.3.0)
       selenium-webdriver (>= 3.0, < 4.0)
+    webrick (1.8.1)
     websocket-driver (0.7.5)
       websocket-extensions (>= 0.1.0)
     websocket-extensions (0.1.5)
@@ -300,6 +303,7 @@ DEPENDENCIES
   simplecov (~> 0.22.0)
   tzinfo-data
   webdrivers (= 4.6.1)
+  webrick
   yard
 
 RUBY VERSION
diff --git a/pkgs/applications/version-management/redmine/gemset.nix b/pkgs/applications/version-management/redmine/gemset.nix
index fda883bed112..ea19f1ef35c2 100644
--- a/pkgs/applications/version-management/redmine/gemset.nix
+++ b/pkgs/applications/version-management/redmine/gemset.nix
@@ -1067,6 +1067,16 @@
     };
     version = "4.6.1";
   };
+  webrick = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "13qm7s0gr2pmfcl7dxrmq38asaza4w0i2n9my4yzs499j731wh8r";
+      type = "gem";
+    };
+    version = "1.8.1";
+  };
   websocket-driver = {
     dependencies = ["websocket-extensions"];
     groups = ["default"];
