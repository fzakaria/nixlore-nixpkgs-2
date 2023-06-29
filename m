From: "Tomas Sedovic" <tomas@sedovic.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] asciidoctor: add the tilt gem
Date: Thu, 29 Jun 2023 08:44:24 +0000
Message-ID: <240499.patch.809f8c3d7abf@nixpkgs.nixlore.dev>
In-Reply-To: <240499@nixpkgs.nixlore.dev>
References: <240499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240499/commits/809f8c3d7abf4b173832dbb90eae004a409100fe
X-GitHub-Login: tomassedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will enable the Asciidoctor's templating feature:

https://docs.asciidoctor.org/asciidoctor/latest/convert/templates/

The ERB templates will work out-of-the box, any other templates (such as Haml
or Slim) would need additional gems installed:

https://github.com/rtomayko/tilt#readme

Fixes: #104815
---
 pkgs/tools/typesetting/asciidoctor/Gemfile    |  1 +
 .../typesetting/asciidoctor/Gemfile.lock      |  4 +++-
 pkgs/tools/typesetting/asciidoctor/gemset.nix | 20 +++++++++++++++++++
 3 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile b/pkgs/tools/typesetting/asciidoctor/Gemfile
index 32e18b53aa65..a485cb2e12c3 100644
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile
+++ b/pkgs/tools/typesetting/asciidoctor/Gemfile
@@ -4,3 +4,4 @@ gem 'asciidoctor-pdf'
 gem 'coderay'
 gem 'pygments.rb'
 gem 'rouge'
+gem 'tilt'
diff --git a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock b/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
index e7b6b5c4644b..efcee15a4823 100644
--- a/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
+++ b/pkgs/tools/typesetting/asciidoctor/Gemfile.lock
@@ -49,6 +49,8 @@ GEM
     rexml (3.2.5)
     rouge (4.0.0)
     ruby-rc4 (0.1.5)
+    temple (0.10.2)
+    thor (1.2.2)
     treetop (1.6.11)
       polyglot (~> 0.3)
     ttfunk (1.7.0)
@@ -64,4 +66,4 @@ DEPENDENCIES
   rouge
 
 BUNDLED WITH
-   2.3.22
+   2.4.13
diff --git a/pkgs/tools/typesetting/asciidoctor/gemset.nix b/pkgs/tools/typesetting/asciidoctor/gemset.nix
index 9c0f96a0b847..533bcdf7e2f4 100644
--- a/pkgs/tools/typesetting/asciidoctor/gemset.nix
+++ b/pkgs/tools/typesetting/asciidoctor/gemset.nix
@@ -238,6 +238,26 @@
     };
     version = "0.1.5";
   };
+  temple = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "09p32vp94sa1mbr0if0adf02yzc4ns00lsmpwns2xbkncwpzrqm4";
+      type = "gem";
+    };
+    version = "0.10.2";
+  };
+  thor = {
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "0k7j2wn14h1pl4smibasw0bp66kg626drxb59z7rzflch99cd4rg";
+      type = "gem";
+    };
+    version = "1.2.2";
+  };
   treetop = {
     dependencies = ["polyglot"];
     groups = ["default"];
