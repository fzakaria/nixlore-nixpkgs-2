From: "pancho horrillo" <pancho@pancho.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caddy1: fix build (#97988)
Date: Tue, 15 Sep 2020 02:47:10 +0000
Message-ID: <98020.patch.09d8be0f609e@nixpkgs.nixlore.dev>
In-Reply-To: <98020@nixpkgs.nixlore.dev>
References: <98020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98020/commits/09d8be0f609e311e5ddac31d360f05b3e6b22b93
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

main.go gets overwritten in order to build caddy with telemetry
disabled, but the global variable `run` got neglected, and this in turn
broke the test in caddy/main_test.go.

This commit fixes that, and build can now complete.

(cherry picked from commit c814b0ef2419c80234d8d20f330155621a9e27c8)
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
