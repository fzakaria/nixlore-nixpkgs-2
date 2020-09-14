From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy1: fix build
Date: Mon, 14 Sep 2020 18:11:42 +0000
Message-ID: <97988.patch.9158633324d6@nixpkgs.nixlore.dev>
In-Reply-To: <97988@nixpkgs.nixlore.dev>
References: <97988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97988/commits/9158633324d6456977878753497d7acc712274d6
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

main.go gets overwritten in order to build caddy with telemetry
disabled, but the global variable `run` got neglected, and this in turn
broke the test in caddy/main_test.go.

This commit fixes that, and build can now complete.
---
 pkgs/servers/caddy/v1.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/caddy/v1.nix b/pkgs/servers/caddy/v1.nix
index 8a18904af2c8..dce4eea84b8a 100644
--- a/pkgs/servers/caddy/v1.nix
+++ b/pkgs/servers/caddy/v1.nix
@@ -21,9 +21,10 @@ buildGoModule rec {
     cat << EOF > caddy/main.go
     package main
     import "github.com/caddyserver/caddy/caddy/caddymain"
+    var run = caddymain.Run // replaced for tests
     func main() {
       caddymain.EnableTelemetry = false
-      caddymain.Run()
+      run()
     }
     EOF
   '';
