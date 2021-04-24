From: =?utf-8?q?Maciej_Kr=C3=BCger?= <mkg20001@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] f pkg
Date: Sat, 24 Apr 2021 21:26:45 +0000
Message-ID: <120566.patch.55834cb3c444@nixpkgs.nixlore.dev>
In-Reply-To: <120566@nixpkgs.nixlore.dev>
References: <120566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120566/commits/55834cb3c4442f1a3eadac26a543752c233f9840
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/chatwoot/Gemfile      |  2 --
 pkgs/servers/chatwoot/Gemfile.lock | 10 +++-------
 pkgs/servers/chatwoot/default.nix  | 28 ++++++++++++++++++++++++----
 pkgs/servers/chatwoot/gemset.nix   | 13 +------------
 4 files changed, 28 insertions(+), 25 deletions(-)

diff --git a/pkgs/servers/chatwoot/Gemfile b/pkgs/servers/chatwoot/Gemfile
index 4f640e804e0c..104d61ea849b 100644
--- a/pkgs/servers/chatwoot/Gemfile
+++ b/pkgs/servers/chatwoot/Gemfile
@@ -57,8 +57,6 @@ gem 'dotenv-rails'
 gem 'foreman'
 gem 'puma'
 gem 'webpacker', '~> 5.x'
-# metrics on heroku
-gem 'barnes'
 
 ##--- gems for authentication & authorization ---##
 gem 'devise'
diff --git a/pkgs/servers/chatwoot/Gemfile.lock b/pkgs/servers/chatwoot/Gemfile.lock
index b319c9103ce8..066c3c75dad7 100644
--- a/pkgs/servers/chatwoot/Gemfile.lock
+++ b/pkgs/servers/chatwoot/Gemfile.lock
@@ -114,9 +114,6 @@ GEM
       faraday_middleware (~> 1.0.0.rc1)
       net-http-persistent (~> 4.0)
       nokogiri (~> 1.11.0.rc2)
-    barnes (0.0.9)
-      multi_json (~> 1)
-      statsd-ruby (~> 1.1)
     bcrypt (3.1.16)
     bindex (0.8.1)
     bootsnap (1.9.1)
@@ -256,7 +253,7 @@ GEM
       mini_mime (~> 1.0)
     google-protobuf (3.18.1)
     google-protobuf (3.18.1-universal-darwin)
-    google-protobuf (3.18.1-x86_64-linux)
+    google-protobuf (3.18.1)
     googleapis-common-protos (1.3.12)
       google-protobuf (~> 3.14)
       googleapis-common-protos-types (~> 1.2)
@@ -278,7 +275,7 @@ GEM
     grpc (1.41.0-universal-darwin)
       google-protobuf (~> 3.17)
       googleapis-common-protos-types (~> 1.0)
-    grpc (1.41.0-x86_64-linux)
+    grpc (1.41.0)
       google-protobuf (~> 3.17)
       googleapis-common-protos-types (~> 1.0)
     haikunator (1.1.1)
@@ -379,7 +376,7 @@ GEM
       racc (~> 1.4)
     nokogiri (1.11.7-x86_64-darwin)
       racc (~> 1.4)
-    nokogiri (1.11.7-x86_64-linux)
+    nokogiri (1.11.7)
       racc (~> 1.4)
     oauth (0.5.6)
     orm_adapter (0.5.0)
@@ -651,7 +648,6 @@ DEPENDENCIES
   attr_extras
   aws-sdk-s3
   azure-storage-blob
-  barnes
   bootsnap
   brakeman
   browser
diff --git a/pkgs/servers/chatwoot/default.nix b/pkgs/servers/chatwoot/default.nix
index 13c41627038d..a2651fd29fcf 100644
--- a/pkgs/servers/chatwoot/default.nix
+++ b/pkgs/servers/chatwoot/default.nix
@@ -18,6 +18,16 @@
 
 with rubyPackages_3_0;
 
+/*
+
+Note when updating:
+We are affected by https://github.com/nix-community/bundix/issues/88 so things need to be manually edited
+$ sed "s|-x86_64-linux||g" -i Gemfile.lock
+
+Barnes needs to be removed in gemfile & lockfile
+
+*/
+
 let
   ruby = ruby_3_0;
 
@@ -125,16 +135,26 @@ stdenv.mkDerivation rec {
   }; */
 
   src = fetchFromGitHub {
-    # owner = "chatwoot";
-    # repo = "chatwoot";
     owner = "mkg20001";
     repo = "chatwoot";
-    rev = "a0656b89c1085dbc06522afdd45e2850770ed2f5";
-    sha256 = "GyuGOumIk1U4RM9or2fKa6wfA2drIChlBiwDPN9Mj/M=";
+    rev = "3a0a9a4637c07180af3ef7d7eed1dd4e20c95443";
+    sha256 = "LztircMoTNTZiGHK5y0xQpEv+0LqpXPxE9ZqVbpaB48=";
     fetchSubmodules = true;
+
+    /* owner = "chatwoot";
+    repo = "chatwoot";
+    rev = "03b1a3d045bbfc221bcf07c8155eccd2d0d88905";
+    sha256 = "dJ3uG8wpuDGzPOZEgRCv1FHyU3pHch+sgsFRlaWxNjY=";
+    fetchSubmodules = true; */
     # rev = "v${version}";
   };
 
+  postPatch = ''
+    cp ${./Gemfile} Gemfile
+    cp ${./Gemfile.lock} Gemfile.lock
+    # sed "s|enable_extension 'pgcrypto'||g" -i ./db/migrate/20200404092329_add_conversation_uuid.rb
+  '';
+
   buildInputs = extraPath;
 
   /* buildPhase = ''
diff --git a/pkgs/servers/chatwoot/gemset.nix b/pkgs/servers/chatwoot/gemset.nix
index 12d6b2dfd222..0017d8de8fe9 100644
--- a/pkgs/servers/chatwoot/gemset.nix
+++ b/pkgs/servers/chatwoot/gemset.nix
@@ -291,17 +291,6 @@
     };
     version = "2.0.2";
   };
-  barnes = {
-    dependencies = ["multi_json" "statsd-ruby"];
-    groups = ["default"];
-    platforms = [];
-    source = {
-      remotes = ["https://rubygems.org"];
-      sha256 = "16v48b6fkp95m3h6vnwync1fh3wrrkj00nyqn30fxwm5a0zqq562";
-      type = "gem";
-    };
-    version = "0.0.9";
-  };
   bcrypt = {
     groups = ["default"];
     platforms = [];
@@ -1584,7 +1573,7 @@
     version = "2.5.8";
   };
   nokogiri = {
-    dependencies = ["mini_portile2" "racc"];
+    dependencies = ["racc"];
     groups = ["default" "development" "test"];
     platforms = [];
     source = {
