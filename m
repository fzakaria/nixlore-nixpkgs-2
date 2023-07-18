From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nokogiri build failure when building ruby+rails environment
Date: Tue, 18 Jul 2023 01:56:15 +0000
Message-ID: <190084.c1639161229@nixpkgs.nixlore.dev>
In-Reply-To: <190084@nixpkgs.nixlore.dev>
References: <190084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190084#issuecomment-1639161229
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I deleted the gemset.nix, ran gemset.nix, got the same diff as you, but still getting the same error when trying to build it :-(

haha, its like I am reliving my past :-)

if you read error carefully, it cant find `mini_portile2 (2.8.2)`

the issue is that nokogiri for ruby platform has different dependencies to precompiled nokogiry

so you can either manually edit lock file to add this diff

```
diff --git a/Gemfile.lock b/Gemfile.lock
index ca24938..c07a703 100644
--- a/Gemfile.lock
+++ b/Gemfile.lock
@@ -59,7 +59,9 @@ GEM
       rb-fsevent (~> 0.10, >= 0.10.3)
       rb-inotify (~> 0.9, >= 0.9.10)
     mercenary (0.4.0)
-    nokogiri (1.15.2)
+    mini_portile2 (2.8.2)
+    nokogiri (1.15.3)
+      mini_portile2 (~> 2.8.2)
       racc (~> 1.4)
     parallel (1.23.0)
     pathutil (0.16.2)

``` 

or

```
nix shell nixpkgs#bundler nixpkgs#protobuf nixpkgs#gnumake nixpkgs#gcc
BUNDLE_FORCE_RUBY_PLATFORM=true bundle install
BUNDLE_FORCE_RUBY_PLATFORM=true bundle update nokogiri
bundix

```

hopefully this is the end of it !

but we should keep this thread open for others to find
