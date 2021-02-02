From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby_3_0: init 3.0.0
Date: Tue, 02 Feb 2021 22:57:12 +0000
Message-ID: <107933.c772071965@nixpkgs.nixlore.dev>
In-Reply-To: <107933@nixpkgs.nixlore.dev>
References: <107933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107933#issuecomment-772071965
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a potential fix. The problem seems to be that when using railsexpress, the source is built twice, and once from git, which doesn't include the bundled gems that the release tarball has. So this just injects them. Might need some fiddling to avoid rebuilds of older Ruby versions though.
```patch
diff --git a/pkgs/development/interpreters/ruby/bundled-gems.nix b/pkgs/development/interpreters/ruby/bundled-gems.nix
new file mode 100644
index 000000000000..6b7f2f20a16b
--- /dev/null
+++ b/pkgs/development/interpreters/ruby/bundled-gems.nix
@@ -0,0 +1,12 @@
+{
+  "3.0.0" = {
+    "minitest-5.14.2"    = "sha256-m0ATOOKHxQzSNUNTtLeB03ZthjyuQTsqG/WF0jcTHpw=";
+    "power_assert-1.2.0" = "sha256-Qfqz2cpGutN/WXKem77D/XRdLyY9GzBovG8hhjtWsGo=";
+    "rake-13.0.3"        = "sha256-xyizOlvQlTQpCnAP8X3As01tMqriOjT0Y8TP5KooM8Y=";
+    "test-unit-3.3.7"    = "sha256-5cg8h+jMiwjjvbUs9Fr57S+5QntkgfWSHDhFadr6e9k=";
+    "rexml-3.2.4"        = "sha256-A2sx88BSvkK3ouaRTzMi2q7M5GsXKAbzj+pClzibe9Y=";
+    "rss-0.2.9"          = "sha256-oEWHa+qbNUViQdTVe5NA2eOgQiZNa0rqnZOYPA/oP6w=";
+    "rbs-1.0.0"          = "sha256-XOoW2A00VODqpvev72VV3e0YwL0rK/+d+MThKGCr7rE=";
+    "typeprof-0.11.0"    = "sha256-2emPq1+ZN6HlQiSGsqPRXL4C0skAL1UapyRwabFlf/I=";
+  };
+}
diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
index 7696b716d02a..0812fcd55bfd 100644
--- a/pkgs/development/interpreters/ruby/default.nix
+++ b/pkgs/development/interpreters/ruby/default.nix
@@ -115,13 +115,28 @@ let
           cp -r ${rubygems}/test/rubygems $sourceRoot/test
         '';
 
-        postPatch = ''
+        postPatch = let
+          bundledGems = (import ./bundled-gems.nix);
+          forThisVersion = bundledGems.${ver.majMinTiny};
+          copyGems = if (lib.versionAtLeast ver.majMin "3.0") then
+            lib.mapAttrsToList (name: hash:
+              let
+                src = fetchurl {
+                  name = "${name}.gem";
+                  inherit hash;
+                  url = "https://rubygems.org/downloads/${name}.gem";
+                };
+              in "cp ${src} gems/${name}.gem") forThisVersion
+          else [];
+        in ''
           sed -i configure.ac -e '/config.guess/d'
           cp --remove-destination ${config}/config.guess tool/
           cp --remove-destination ${config}/config.sub tool/
           # Make the build reproducible for ruby <= 2.7
           # See https://github.com/ruby/io-console/commit/679a941d05d869f5e575730f6581c027203b7b26#diff-d8422f096931c58d4463e2489f62a228b0f24f0492950ba88c8c89a0d741cfe6
           sed -i ext/io/console/io-console.gemspec -e '/s\.date/d'
+
+          ${lib.concatStringsSep "\n" copyGems}
         '';
 
         # Force the revision.h generation. Somehow `revision.tmp` is an empty
```
