From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JRuby should apply same Ruby patch to change default GEM_HOME
Date: Sat, 11 Jul 2020 18:42:03 +0000
Message-ID: <92948.c657109803@nixpkgs.nixlore.dev>
In-Reply-To: <92948@nixpkgs.nixlore.dev>
References: <92948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92948#issuecomment-657109803
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch is sensible for JRuby 9.2.9.0
I'm not sure if we must also set the same `use_shebang` change or the _NIX_POST_EXTRACT_FILES_HOOK_

```patch
diff --git a/lib/ruby/stdlib/rubygems/path_support.rb b/lib/ruby/stdlib/rubygems/path_support.rb
index 618bc793c4..2f8d00111c 100644
--- a/lib/ruby/stdlib/rubygems/path_support.rb
+++ b/lib/ruby/stdlib/rubygems/path_support.rb
@@ -23,7 +23,7 @@ class Gem::PathSupport
   # hashtable, or defaults to ENV, the system environment.
   #
   def initialize(env)
-    @home     = env["GEM_HOME"] || Gem.default_dir
+    @home     = env["GEM_HOME"] || Gem.user_dir
 
     if File::ALT_SEPARATOR then
       @home   = @home.gsub(File::ALT_SEPARATOR, File::SEPARATOR)
```
