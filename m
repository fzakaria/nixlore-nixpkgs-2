From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] upgrade
Date: Sat, 24 Apr 2021 21:26:48 +0000
Message-ID: <120566.patch.b614c3c3ab85@nixpkgs.nixlore.dev>
In-Reply-To: <120566@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566/commits/b614c3c3ab85629ee78ed6bba5a3abd49d752bf9
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/chatwoot/Gemfile      |  5 ++++-
 pkgs/servers/chatwoot/Gemfile.lock | 10 +++++++---
 pkgs/servers/chatwoot/default.nix  | 12 ++++++++++--
 pkgs/servers/chatwoot/gemset.nix   | 21 ++++++++++++++++-----
 4 files changed, 37 insertions(+), 11 deletions(-)

diff --git a/pkgs/servers/chatwoot/Gemfile b/pkgs/servers/chatwoot/Gemfile
index 104d61ea849b..bca6463d5fc2 100644
--- a/pkgs/servers/chatwoot/Gemfile
+++ b/pkgs/servers/chatwoot/Gemfile
@@ -57,6 +57,8 @@ gem 'dotenv-rails'
 gem 'foreman'
 gem 'puma'
 gem 'webpacker', '~> 5.x'
+# metrics on heroku
+gem 'barnes'
 
 ##--- gems for authentication & authorization ---##
 gem 'devise'
@@ -142,6 +144,8 @@ group :test do
   gem 'cypress-on-rails', '~> 1.0'
   # fast cleaning of database
   gem 'database_cleaner'
+  # mock http calls
+  gem 'webmock'
 end
 
 group :development, :test do
@@ -169,5 +173,4 @@ group :development, :test do
   gem 'simplecov', '0.17.1', require: false
   gem 'spring'
   gem 'spring-watcher-listen'
-  gem 'webmock'
 end
diff --git a/pkgs/servers/chatwoot/Gemfile.lock b/pkgs/servers/chatwoot/Gemfile.lock
index 066c3c75dad7..b319c9103ce8 100644
--- a/pkgs/servers/chatwoot/Gemfile.lock
+++ b/pkgs/servers/chatwoot/Gemfile.lock
@@ -114,6 +114,9 @@ GEM
       faraday_middleware (~> 1.0.0.rc1)
       net-http-persistent (~> 4.0)
       nokogiri (~> 1.11.0.rc2)
+    barnes (0.0.9)
+      multi_json (~> 1)
+      statsd-ruby (~> 1.1)
     bcrypt (3.1.16)
     bindex (0.8.1)
     bootsnap (1.9.1)
@@ -253,7 +256,7 @@ GEM
       mini_mime (~> 1.0)
     google-protobuf (3.18.1)
     google-protobuf (3.18.1-universal-darwin)
-    google-protobuf (3.18.1)
+    google-protobuf (3.18.1-x86_64-linux)
     googleapis-common-protos (1.3.12)
       google-protobuf (~> 3.14)
       googleapis-common-protos-types (~> 1.2)
@@ -275,7 +278,7 @@ GEM
     grpc (1.41.0-universal-darwin)
       google-protobuf (~> 3.17)
       googleapis-common-protos-types (~> 1.0)
-    grpc (1.41.0)
+    grpc (1.41.0-x86_64-linux)
       google-protobuf (~> 3.17)
       googleapis-common-protos-types (~> 1.0)
     haikunator (1.1.1)
@@ -376,7 +379,7 @@ GEM
       racc (~> 1.4)
     nokogiri (1.11.7-x86_64-darwin)
       racc (~> 1.4)
-    nokogiri (1.11.7)
+    nokogiri (1.11.7-x86_64-linux)
       racc (~> 1.4)
     oauth (0.5.6)
     orm_adapter (0.5.0)
@@ -648,6 +651,7 @@ DEPENDENCIES
   attr_extras
   aws-sdk-s3
   azure-storage-blob
+  barnes
   bootsnap
   brakeman
   browser
diff --git a/pkgs/servers/chatwoot/default.nix b/pkgs/servers/chatwoot/default.nix
index 1c1a06553abd..bfb5c81369e8 100644
--- a/pkgs/servers/chatwoot/default.nix
+++ b/pkgs/servers/chatwoot/default.nix
@@ -136,6 +136,14 @@ stdenv.mkDerivation rec {
   };
 
   src = fetchFromGitHub {
+    owner = "chatwoot";
+    repo = "chatwoot";
+    rev = "a7623041bf9b2a89841da0cec0985738629b8db6";
+    sha256 = "kVOUKCztcfT7KG8qhlc/Du9ReDkOu6lInPxiof1o730=";
+    fetchSubmodules = false;
+  };
+
+  /* src = fetchFromGitHub {
     owner = "mkg20001";
     repo = "chatwoot";
     rev = "3a0a9a4637c07180af3ef7d7eed1dd4e20c95443";
@@ -146,9 +154,9 @@ stdenv.mkDerivation rec {
     repo = "chatwoot";
     rev = "03b1a3d045bbfc221bcf07c8155eccd2d0d88905";
     sha256 = "dJ3uG8wpuDGzPOZEgRCv1FHyU3pHch+sgsFRlaWxNjY=";
-    fetchSubmodules = true; */
+    fetchSubmodules = true; /
     # rev = "v${version}";
-  };
+  }; */
 
   postPatch = ''
     cp ${./Gemfile} Gemfile
diff --git a/pkgs/servers/chatwoot/gemset.nix b/pkgs/servers/chatwoot/gemset.nix
index 0017d8de8fe9..ca01cd4efcb9 100644
--- a/pkgs/servers/chatwoot/gemset.nix
+++ b/pkgs/servers/chatwoot/gemset.nix
@@ -291,6 +291,17 @@
     };
     version = "2.0.2";
   };
+  barnes = {
+    dependencies = ["multi_json" "statsd-ruby"];
+    groups = ["default"];
+    platforms = [];
+    source = {
+      remotes = ["https://rubygems.org"];
+      sha256 = "16v48b6fkp95m3h6vnwync1fh3wrrkj00nyqn30fxwm5a0zqq562";
+      type = "gem";
+    };
+    version = "0.0.9";
+  };
   bcrypt = {
     groups = ["default"];
     platforms = [];
@@ -451,7 +462,7 @@
   };
   crack = {
     dependencies = ["rexml"];
-    groups = ["default" "development" "test"];
+    groups = ["default" "test"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
@@ -1072,7 +1083,7 @@
     version = "1.3.7";
   };
   hashdiff = {
-    groups = ["default" "development" "test"];
+    groups = ["default" "test"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
@@ -1573,7 +1584,7 @@
     version = "2.5.8";
   };
   nokogiri = {
-    dependencies = ["racc"];
+    dependencies = ["mini_portile2" "racc"];
     groups = ["default" "development" "test"];
     platforms = [];
     source = {
@@ -2604,7 +2615,7 @@
   };
   webmock = {
     dependencies = ["addressable" "crack" "hashdiff"];
-    groups = ["development" "test"];
+    groups = ["test"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
@@ -2657,7 +2668,7 @@
     version = "0.7.5";
   };
   websocket-extensions = {
-    groups = ["default" "development" "test"];
+    groups = ["default"];
     platforms = [];
     source = {
       remotes = ["https://rubygems.org"];
