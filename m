From: "Dmytro Kostiuchenko" <edio@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Enable asciidoctor-rouge extension
Date: Sun, 16 Jan 2022 21:57:26 +0000
Message-ID: <155265.patch.358ff9897676@nixpkgs.nixlore.dev>
In-Reply-To: <155265@nixpkgs.nixlore.dev>
References: <155265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155265/commits/358ff989767672c8bb4ecc4dd71a699f798d09d7
X-GitHub-Login: koiuo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../typesetting/asciidoctor-with-extensions/Gemfile   |  1 +
 .../asciidoctor-with-extensions/Gemfile.lock          |  4 ++++
 .../asciidoctor-with-extensions/gemset.nix            | 11 +++++++++++
 3 files changed, 16 insertions(+)

diff --git a/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile b/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile
index 3675775e1688..9e65ac43afa1 100644
--- a/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile
+++ b/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile
@@ -7,6 +7,7 @@ gem 'asciidoctor-html5s'
 gem 'asciidoctor-mathematical'
 gem 'asciidoctor-pdf'
 gem 'asciidoctor-revealjs'
+gem 'asciidoctor-rouge'
 gem 'coderay'
 gem 'pygments.rb'
 gem 'rouge'
diff --git a/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile.lock b/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile.lock
index eba0e0d1f9fe..98418e183d45 100644
--- a/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile.lock
+++ b/pkgs/tools/typesetting/asciidoctor-with-extensions/Gemfile.lock
@@ -44,6 +44,9 @@ GEM
       asciidoctor (>= 2.0.0, < 3.0.0)
       concurrent-ruby (~> 1.0)
       thread_safe (~> 0.3.5)
+    asciidoctor-rouge (0.4.0)
+      asciidoctor (>= 1.5.6, < 2.1)
+      rouge (>= 2.2, < 4)
     asciimath (2.0.3)
     bibtex-ruby (5.1.6)
       latex-decode (~> 0.0)
@@ -127,6 +130,7 @@ DEPENDENCIES
   asciidoctor-mathematical
   asciidoctor-pdf
   asciidoctor-revealjs
+  asciidoctor-rouge
   coderay
   pygments.rb
   rouge
diff --git a/pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix b/pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix
index 72421655f695..e88f9701d0d3 100644
--- a/pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix
+++ b/pkgs/tools/typesetting/asciidoctor-with-extensions/gemset.nix
@@ -137,6 +137,17 @@
     };
     version = "4.1.0";
   };
+  asciidoctor-rouge = {
+    dependencies = ["asciidoctor" "rouge"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "197sbzs9km58pgfqdnnglhqr7anhb0m330cv1vxfc3s2qz106zjz";
+      type = "gem";
+    };
+    version = "0.4.0";
+  };
   asciimath = {
     groups = ["default"];
     platforms = [];
