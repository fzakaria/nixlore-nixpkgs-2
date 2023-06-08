From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] foundationdb: 7.1.30 -> 7.1.32
Date: Thu, 08 Jun 2023 11:57:49 +0000
Message-ID: <236642.patch.b0613d65f1ac@nixpkgs.nixlore.dev>
In-Reply-To: <236642@nixpkgs.nixlore.dev>
References: <236642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236642/commits/b0613d65f1acfd9b4310b109e55b259524016001
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/cmake.nix   | 4 ++--
 pkgs/servers/foundationdb/default.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index f01b20c93865..337d671275ad 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -21,7 +21,7 @@ let
 
   makeFdb =
     { version
-    , sha256
+    , hash
     , rev ? "refs/tags/${version}"
     , officialRelease ? true
     , patches ? []
@@ -34,7 +34,7 @@ let
         src = fetchFromGitHub {
           owner = "apple";
           repo  = "foundationdb";
-          inherit rev sha256;
+          inherit rev hash;
         };
 
         buildInputs = [ ssl boost msgpack toml11 ];
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 560b4ae892fc..b9157dda9e3e 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -9,8 +9,8 @@ let
   cmakeBuild = import ./cmake.nix args;
 in {
   foundationdb71 = cmakeBuild {
-    version = "7.1.30";
-    sha256  = "sha256-dAnAE1m2NZLHgP4QJvURBPcxArXvWWdhqEYwh3tU+tU";
+    version = "7.1.32";
+    hash    = "sha256-CNJ4w1ECadj2KtcfbBPBQpXQeq9BAiw54hUgRTWPFzY=";
     boost   = boost178;
     ssl     = openssl;
 
