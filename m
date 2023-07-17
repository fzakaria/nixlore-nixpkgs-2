From: "Jacob Moody" <moody@posixcafe.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] lib: add fetchFromShitHub
Date: Mon, 17 Jul 2023 03:57:01 +0000
Message-ID: <243902.patch.c2752aaa5450@nixpkgs.nixlore.dev>
In-Reply-To: <243902@nixpkgs.nixlore.dev>
References: <243902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243902/commits/c2752aaa54505b04155cb79053d61082114c0516
X-GitHub-Login: majiru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchshithub/default.nix | 37 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/build-support/fetchshithub/default.nix

diff --git a/pkgs/build-support/fetchshithub/default.nix b/pkgs/build-support/fetchshithub/default.nix
new file mode 100644
index 000000000000..7b613b4c5d44
--- /dev/null
+++ b/pkgs/build-support/fetchshithub/default.nix
@@ -0,0 +1,37 @@
+{ fetchgit, fetchzip, lib }:
+
+lib.makeOverridable (
+  { owner
+  , repo
+  , rev
+  , protocol ? "git"
+  , domain ? "shithub.us"
+  , name ? "source"
+  , leaveDotGit ? false
+  , deepClone ? false
+  , ... # For hash agility
+  } @ args:
+
+  let
+    passthruAttrs = removeAttrs args [ "protocol" "domain" "owner" "repo" "rev" "leaveDotGit" "deepClone" ];
+
+    useFetchGit = leaveDotGit || deepClone;
+    fetcher = if useFetchGit then fetchgit else fetchzip;
+
+    gitRepoUrl = "${protocol}://${domain}/${owner}/${repo}";
+
+    fetcherArgs = (if useFetchGit then {
+      # git9 does not support shallow fetches
+      inherit rev leaveDotGit;
+      url = gitRepoUrl;
+    } else {
+      url = "https://${domain}/${owner}/${repo}/${rev}/snap.tar.gz";
+
+      passthru = {
+        inherit gitRepoUrl;
+      };
+    }) // passthruAttrs // { inherit name; };
+  in
+
+  fetcher fetcherArgs // { meta.homepage = "https://${domain}/${owner}/${repo}/HEAD/info.html"; inherit rev; }
+)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6194bb7a42aa..958ec1f62f07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1122,6 +1122,8 @@ with pkgs;
 
   fetchFromGitiles = callPackage ../build-support/fetchgitiles { };
 
+  fetchFromShitHub = callPackage ../build-support/fetchshithub { };
+
   fetchFromRepoOrCz = callPackage ../build-support/fetchrepoorcz { };
 
   fetchgx = callPackage ../build-support/fetchgx { };
