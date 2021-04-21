From: "netcrns" <jason.wing@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] nixos/sozu: take strings and paths, instead of just strings
Date: Wed, 21 Apr 2021 00:33:47 +0000
Message-ID: <120010.patch.6ffdfd5a365b@nixpkgs.nixlore.dev>
In-Reply-To: <120010@nixpkgs.nixlore.dev>
References: <120010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120010/commits/6ffdfd5a365b211e37a65a71ff0c0074343f45b9
X-GitHub-Login: netcrns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/sozu.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/sozu.nix b/nixos/modules/services/networking/sozu.nix
index 6f36549be170..982f8f139ba1 100644
--- a/nixos/modules/services/networking/sozu.nix
+++ b/nixos/modules/services/networking/sozu.nix
@@ -42,7 +42,7 @@ in
 
         options = {
           saved_state = mkOption {
-            type = types.str;
+            type = types.either types.str types.path;
             default = "/run/sozu/state.json";
             description = ''
               Path to a file sozu can use to load an initial configuration state
@@ -103,7 +103,7 @@ in
           };
 
           command_socket = mkOption {
-            type = types.str;
+            type = types.either types.str types.path;
             default = "/run/sozu/sozu.sock";
             description = ''
               Path to the unix socket file used to send commands to sozu.
@@ -211,7 +211,7 @@ in
           };
 
           pid_file_path = mkOption {
-            type = types.str;
+            type = types.either types.str types.path;
             default = "/run/sozu/sozu.pid";
             description = ''
               PID file is a file containing the PID of the master process of sozu.
