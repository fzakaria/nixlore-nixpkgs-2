From: "Jente Hidskes Ankarberg" <jente@griffin.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] foundationdb: remove unused branch parameter to cmakeBuild
Date: Wed, 08 Feb 2023 16:31:51 +0000
Message-ID: <215336.patch.3c78f8bbaf49@nixpkgs.nixlore.dev>
In-Reply-To: <215336@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336/commits/3c78f8bbaf49e7b926c4eb2866f926725d1135ac
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/foundationdb/cmake.nix   | 1 -
 pkgs/servers/foundationdb/default.nix | 1 -
 2 files changed, 2 deletions(-)

diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
index cdf8267c6abf..e321440b910c 100644
--- a/pkgs/servers/foundationdb/cmake.nix
+++ b/pkgs/servers/foundationdb/cmake.nix
@@ -16,7 +16,6 @@ let
 
   makeFdb =
     { version
-    , branch # unused
     , sha256
     , rev ? "refs/tags/${version}"
     , officialRelease ? true
diff --git a/pkgs/servers/foundationdb/default.nix b/pkgs/servers/foundationdb/default.nix
index 69e4ad9bd018..3ca15ee6cc6e 100644
--- a/pkgs/servers/foundationdb/default.nix
+++ b/pkgs/servers/foundationdb/default.nix
@@ -79,7 +79,6 @@ in with builtins; {
 
   foundationdb61 = cmakeBuild {
     version = "6.1.13";
-    branch  = "release-6.1";
     sha256  = "10vd694dcnh2pp91mri1m80kfbwjanhiy50c53c5ncqfa6pwvk00";
 
     patches = [
