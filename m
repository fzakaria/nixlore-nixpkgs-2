From: "Philipp Bartsch" <phil@grmr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/redis: improve description
Date: Thu, 16 Jul 2020 15:03:37 +0000
Message-ID: <93277.patch.427d2f948969@nixpkgs.nixlore.dev>
In-Reply-To: <93277@nixpkgs.nixlore.dev>
References: <93277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93277/commits/427d2f94896984d94adbaed0c029cf1b94f94c0c
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/redis.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/redis.nix b/nixos/modules/services/databases/redis.nix
index f1777854e141..ca41b43efe44 100644
--- a/nixos/modules/services/databases/redis.nix
+++ b/nixos/modules/services/databases/redis.nix
@@ -66,7 +66,11 @@ in
       port = mkOption {
         type = types.int;
         default = 6379;
-        description = "The port for Redis to listen to.";
+        description = ''
+          The port for Redis to listen to. If port 0 is specified Redis will
+          not listen on a TCP socket.
+        '';
+        example = 0;
       };
 
       vmOverCommit = mkOption {
