From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] timescaledb-tune: 0.13.0 -> 0.13.1
Date: Sat, 13 Aug 2022 21:56:41 +0000
Message-ID: <186518.patch.8d90e0d0039f@nixpkgs.nixlore.dev>
In-Reply-To: <186518@nixpkgs.nixlore.dev>
References: <186518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186518/commits/8d90e0d0039f002f75a4eef954b54ced574359ed
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/timescale/timescaledb-tune/releases/tag/v0.13.1
---
 .../tools/database/timescaledb-tune/default.nix     |  4 ++--
 .../database/timescaledb-tune/fixMinMaxConn.diff    | 13 -------------
 2 files changed, 2 insertions(+), 15 deletions(-)
 delete mode 100644 pkgs/development/tools/database/timescaledb-tune/fixMinMaxConn.diff

diff --git a/pkgs/development/tools/database/timescaledb-tune/default.nix b/pkgs/development/tools/database/timescaledb-tune/default.nix
index 28b0506ff180..195a5b8b18e2 100644
--- a/pkgs/development/tools/database/timescaledb-tune/default.nix
+++ b/pkgs/development/tools/database/timescaledb-tune/default.nix
@@ -2,13 +2,13 @@
 
 buildGoModule rec {
   pname = "timescaledb-tune";
-  version = "0.13.0";
+  version = "0.13.1";
 
   src = fetchFromGitHub {
     owner = "timescale";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-YZMjgEnZKxmGIO9gK00JXBpBRvNgZoXNA/cNieovT+g=";
+    sha256 = "sha256-sCwMLVp4MCTJ5ZgALDs+of+upYMQeHz3xRk4YD2g23M=";
   };
 
   vendorSha256 = "sha256-n2jrg9FiR/gSrbds/QVV8Duf7BTEs36yYi4F3Ve+d0E=";
diff --git a/pkgs/development/tools/database/timescaledb-tune/fixMinMaxConn.diff b/pkgs/development/tools/database/timescaledb-tune/fixMinMaxConn.diff
deleted file mode 100644
index 3a0110476cce..000000000000
--- a/pkgs/development/tools/database/timescaledb-tune/fixMinMaxConn.diff
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/pkg/pgtune/misc.go b/pkg/pgtune/misc.go
-index 1fceb6e..3e76be5 100644
---- a/pkg/pgtune/misc.go
-+++ b/pkg/pgtune/misc.go
-@@ -35,7 +35,7 @@ const (
- 	// If you want to lower this value, consider that Patroni will not accept anything less than 25 as
- 	// a valid max_connections and will replace it with 100, per
- 	// https://github.com/zalando/patroni/blob/00cc62726d6df25d31f9b0baa082c83cd3f7bef9/patroni/postgresql/config.py#L280
--	minMaxConns = 25
-+	minMaxConns = 20
- )
- 
- // MaxConnectionsDefault is the recommended default value for max_connections.
