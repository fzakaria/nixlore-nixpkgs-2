From: "Jeff Slight" <jslight90@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gitlab: add option for rbtrace support
Date: Tue, 22 Dec 2020 22:46:47 +0000
Message-ID: <107427.patch.97671daa2ce0@nixpkgs.nixlore.dev>
In-Reply-To: <107427@nixpkgs.nixlore.dev>
References: <107427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107427/commits/97671daa2ce054edaf1b14fc47c1ff24eeeecb37
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/defaultUnicornConfig.rb | 2 ++
 nixos/modules/services/misc/gitlab.nix              | 9 +++++++++
 2 files changed, 11 insertions(+)

diff --git a/nixos/modules/services/misc/defaultUnicornConfig.rb b/nixos/modules/services/misc/defaultUnicornConfig.rb
index 0b58c59c7a51..fbab110eed91 100644
--- a/nixos/modules/services/misc/defaultUnicornConfig.rb
+++ b/nixos/modules/services/misc/defaultUnicornConfig.rb
@@ -49,6 +49,8 @@ before_fork do |server, worker|
 end
 
 after_fork do |server, worker|
+  require 'rbtrace' if ENV['ENABLE_RBTRACE']
+
   # per-process listener ports for debugging/admin/migrations
   # addr = "127.0.0.1:#{9293 + worker.nr}"
   # server.listen(addr, :tries => -1, :delay => 5, :tcp_nopush => true)
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 3ee7a81dc375..45cbd9ac4e49 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -148,6 +148,7 @@ let
     GITLAB_REDIS_CONFIG_FILE = pkgs.writeText "redis.yml" (builtins.toJSON redisConfig);
     prometheus_multiproc_dir = "/run/gitlab";
     RAILS_ENV = "production";
+    ENABLE_RBTRACE = if cfg.rbtrace then "1" else "0";
   };
 
   gitlab-rake = pkgs.stdenv.mkDerivation {
@@ -540,6 +541,14 @@ in {
         '';
       };
 
+      rbtrace = mkOption {
+        type = types.bool;
+        default = false;
+        description = ''
+          Enable rbtrace for the unicorn processes.
+        '';
+      };
+
       extraShellConfig = mkOption {
         type = types.attrs;
         default = {};
