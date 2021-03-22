From: "Masanori Ogino" <167209+omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] kramdown-rfc2629: 1.3.37 -> 1.4.1
Date: Mon, 22 Mar 2021 21:22:49 +0000
Message-ID: <117283.patch.7b433eb31f63@nixpkgs.nixlore.dev>
In-Reply-To: <117283@nixpkgs.nixlore.dev>
References: <117283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117283/commits/7b433eb31f634b67d58364632f0611abffdabf4d
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Masanori Ogino <167209+omasanori@users.noreply.github.com>
---
 pkgs/tools/text/kramdown-rfc2629/Gemfile.lock |  8 +++++---
 pkgs/tools/text/kramdown-rfc2629/gemset.nix   | 19 +++++++++++++++----
 2 files changed, 20 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/text/kramdown-rfc2629/Gemfile.lock b/pkgs/tools/text/kramdown-rfc2629/Gemfile.lock
index feab5cddf995..696491158146 100644
--- a/pkgs/tools/text/kramdown-rfc2629/Gemfile.lock
+++ b/pkgs/tools/text/kramdown-rfc2629/Gemfile.lock
@@ -3,11 +3,13 @@ GEM
   specs:
     certified (1.0.0)
     json_pure (2.5.1)
-    kramdown (1.17.0)
-    kramdown-rfc2629 (1.3.37)
+    kramdown (2.3.1)
+      rexml
+    kramdown-rfc2629 (1.4.1)
       certified (~> 1.0)
       json_pure (~> 2.0)
-      kramdown (~> 1.17.0)
+      kramdown (~> 2.3.0)
+    rexml (3.2.4)
 
 PLATFORMS
   ruby
diff --git a/pkgs/tools/text/kramdown-rfc2629/gemset.nix b/pkgs/tools/text/kramdown-rfc2629/gemset.nix
index f0b6c39a3599..a0edef8ff503 100644
--- a/pkgs/tools/text/kramdown-rfc2629/gemset.nix
+++ b/pkgs/tools/text/kramdown-rfc2629/gemset.nix
@@ -20,14 +20,15 @@
     version = "2.5.1";
   };
   kramdown = {
+    dependencies = ["rexml"];
     groups = ["default"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "1n1c4jmrh5ig8iv1rw81s4mw4xsp4v97hvf8zkigv4hn5h542qjq";
+      sha256 = "0jdbcjv4v7sj888bv3vc6d1dg4ackkh7ywlmn9ln2g9alk7kisar";
       type = "gem";
     };
-    version = "1.17.0";
+    version = "2.3.1";
   };
   kramdown-rfc2629 = {
     dependencies = ["certified" "json_pure" "kramdown"];
@@ -35,9 +36,19 @@
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
-      sha256 = "16m08q5bgib3i54bb9p3inrxb1xksiybs9zj1rnncq492gcqqv4j";
+      sha256 = "1p1iviq8q9za2hg0vqyrarrc3mqfskgp7spxp37xj0kl3g89vswq";
       type = "gem";
     };
-    version = "1.3.37";
+    version = "1.4.1";
+  };
+  rexml = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "1mkvkcw9fhpaizrhca0pdgjcrbns48rlz4g6lavl5gjjq3rk2sq3";
+      type = "gem";
+    };
+    version = "3.2.4";
   };
 }
