From: "Thomas Frank" <thomas.frank@esrlabs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add option for ruby gems to not modify RUBYLIB
Date: Wed, 15 Feb 2023 07:56:21 +0000
Message-ID: <216452.patch.31cfee01560e@nixpkgs.nixlore.dev>
In-Reply-To: <216452@nixpkgs.nixlore.dev>
References: <216452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216452/commits/31cfee01560e109bcca57eac86e4969627865feb
X-GitHub-Login: ThoFrank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ruby-modules/gem/default.nix       | 2 ++
 pkgs/development/ruby-modules/gem/gem-post-build.rb | 6 ++++--
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ruby-modules/gem/default.nix b/pkgs/development/ruby-modules/gem/default.nix
index dbb9e4f451cc..7764102dde3a 100644
--- a/pkgs/development/ruby-modules/gem/default.nix
+++ b/pkgs/development/ruby-modules/gem/default.nix
@@ -46,6 +46,7 @@ lib.makeOverridable (
 # If you need to apply patches, make sure to set `dontBuild = false`;
 , dontBuild ? true
 , dontInstallManpages ? false
+, dontAddToRubylib ? false
 , propagatedBuildInputs ? []
 , propagatedUserEnvPkgs ? []
 , buildFlags ? []
@@ -87,6 +88,7 @@ stdenv.mkDerivation ((builtins.removeAttrs attrs ["source"]) // {
   inherit dontBuild;
   inherit dontStrip;
   gemType = type;
+  inherit dontAddToRubylib;
 
   nativeBuildInputs = [
     ruby makeWrapper
diff --git a/pkgs/development/ruby-modules/gem/gem-post-build.rb b/pkgs/development/ruby-modules/gem/gem-post-build.rb
index b754f9459861..0fe89950ec95 100644
--- a/pkgs/development/ruby-modules/gem/gem-post-build.rb
+++ b/pkgs/development/ruby-modules/gem/gem-post-build.rb
@@ -46,8 +46,10 @@ end
 # add this gem to the GEM_PATH for dependencies
 File.open("#{out}/nix-support/setup-hook", "a") do |f|
   f.puts("addToSearchPath GEM_PATH #{gem_home}")
-  spec.require_paths.each do |dir|
-    f.puts("addToSearchPath RUBYLIB #{install_path}/#{dir}")
+  if ENV["dontAddToRubylib"] == "false"
+    spec.require_paths.each do |dir|
+      f.puts("addToSearchPath RUBYLIB #{install_path}/#{dir}")
+    end
   end
 end
 
