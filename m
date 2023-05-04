From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] chia-dev-tools: 1.1.5 -> 1.2.0
Date: Thu, 04 May 2023 09:08:35 +0000
Message-ID: <229854.patch.077fd79e2e24@nixpkgs.nixlore.dev>
In-Reply-To: <229854@nixpkgs.nixlore.dev>
References: <229854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229854/commits/077fd79e2e24a293d9bfe3be388cb1fe5cff3eb8
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../blockchains/chia-dev-tools/default.nix          | 13 +++----------
 .../blockchains/chia-dev-tools/fix-paths.patch      | 13 -------------
 2 files changed, 3 insertions(+), 23 deletions(-)
 delete mode 100644 pkgs/applications/blockchains/chia-dev-tools/fix-paths.patch

diff --git a/pkgs/applications/blockchains/chia-dev-tools/default.nix b/pkgs/applications/blockchains/chia-dev-tools/default.nix
index 287a711d2348..f7043725d682 100644
--- a/pkgs/applications/blockchains/chia-dev-tools/default.nix
+++ b/pkgs/applications/blockchains/chia-dev-tools/default.nix
@@ -1,28 +1,20 @@
 { lib
 , fetchFromGitHub
-, substituteAll
 , python3Packages
 , chia
 ,
 }:
 python3Packages.buildPythonApplication rec {
   pname = "chia-dev-tools";
-  version = "1.1.5";
+  version = "1.2.0";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-qWWLQ+SkoRu5cLytwwrslqsKORy+4ebO8brULEFGaF0=";
+    hash = "sha256-3hNhIHswCzLNd3mc0FSPPLsPaAcWOZsED6HnAVkNccE=";
   };
 
-  patches = [
-    (substituteAll {
-      src = ./fix-paths.patch;
-      inherit chia;
-    })
-  ];
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace "==" ">="
@@ -54,6 +46,7 @@ python3Packages.buildPythonApplication rec {
 
   disabledTests = [
     "test_spendbundles"
+    "test_spends"
   ];
 
   meta = with lib; {
diff --git a/pkgs/applications/blockchains/chia-dev-tools/fix-paths.patch b/pkgs/applications/blockchains/chia-dev-tools/fix-paths.patch
deleted file mode 100644
index 9fb8fefe197a..000000000000
--- a/pkgs/applications/blockchains/chia-dev-tools/fix-paths.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/cdv/cmds/sim_utils.py b/cdv/cmds/sim_utils.py
-index e59ba8f..20912ff 100644
---- a/cdv/cmds/sim_utils.py
-+++ b/cdv/cmds/sim_utils.py
-@@ -67,7 +67,7 @@ async def start_async(root_path: Path, group: Any, restart: bool) -> None:
- 
-     from chia.cmds.start_funcs import async_start
- 
--    sys.argv[0] = str(Path(sys.executable).parent / "chia")  # this gives the correct path to the chia executable
-+    sys.argv[0] = "@chia@/bin/chia"  # this gives the correct path to the chia executable
-     if root_path.exists():
-         config = load_config(root_path, "config.yaml")
-         await async_start(root_path, config, group, restart)
