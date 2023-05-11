From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby_3_0: unpin openssl_1_1
Date: Thu, 11 May 2023 12:17:03 +0000
Message-ID: <229890.c1543891730@nixpkgs.nixlore.dev>
In-Reply-To: <229890@nixpkgs.nixlore.dev>
References: <229890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229890#issuecomment-1543891730
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch below seem to fix the build. (The backtrace show that openssl is required by `lib/ruby/3.0.0/net/https.rb`, so the root cause could be deep down.
```diff
--- a/pkgs/top-level/ruby-packages.nix
+++ b/pkgs/top-level/ruby-packages.nix
@@ -2356,7 +2356,7 @@
     version = "2.5.9";
   };
   nokogiri = {
-    dependencies = ["mini_portile2" "racc"];
+    dependencies = ["mini_portile2" "racc" "openssl"];
     groups = ["default"];
     platforms = [];
     source = {
```
