From: "Anna Aurora" <anna@annaaurora.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystalline: init at 0.7.0
Date: Sun, 06 Mar 2022 15:27:30 +0000
Message-ID: <163021.patch.0daf74a25810@nixpkgs.nixlore.dev>
In-Reply-To: <163021@nixpkgs.nixlore.dev>
References: <163021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163021/commits/0daf74a25810ae15072e500846efbbddf35ad644
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/tools/crystalline/default.nix | 35 +++++++++++++++++++
 pkgs/development/tools/crystalline/shards.nix | 22 ++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/tools/crystalline/default.nix
 create mode 100644 pkgs/development/tools/crystalline/shards.nix

diff --git a/pkgs/development/tools/crystalline/default.nix b/pkgs/development/tools/crystalline/default.nix
new file mode 100644
index 000000000000..7055c571ebc7
--- /dev/null
+++ b/pkgs/development/tools/crystalline/default.nix
@@ -0,0 +1,35 @@
+{ lib, fetchFromGitHub, crystal, }:
+
+crystal.buildCrystalPackage rec {
+  version = "0.7.0";
+  pname = "crystalline";
+
+  src = fetchFromGitHub {
+    ownerr = "elbywan";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "";
+  };
+
+  postPatch = ''
+    export HOME=$TMP
+  '';
+
+  format = "shards";
+
+  # Update with
+  #   nix-shell -p crystal2nix --run
+  # with crystalline's shard.lock file in the current directory
+  shardsFile = ./shards.nix;
+
+  crystalBinaries.pname.src = "src/${pname}.cr";
+
+  meta = with lib; {
+    description = "A Language Server for Crystal";
+    homepage = "https://github.com/elbywan/crystalline";
+    license = licenses.mit;
+    maintainers = with maintainers; [ annaaurora ];
+    platforms = [ "x86_64-linux" "i686-linux" "x86_64-darwin" ];
+    #broken = lib.versionOlder crystal.version "1.0";
+  };
+}
diff --git a/pkgs/development/tools/crystalline/shards.nix b/pkgs/development/tools/crystalline/shards.nix
new file mode 100644
index 000000000000..5833fe40ac5b
--- /dev/null
+++ b/pkgs/development/tools/crystalline/shards.nix
@@ -0,0 +1,22 @@
+{
+  bisect = {
+    url = "https://github.com/spider-gazelle/bisect.git";
+    rev = "v1.2.1";
+    sha256 = "1ddz7fag1l65m6g0vw6xa96yv00rdwjj2z69k26rvyz37qk9ccqg";
+  };
+  priority-queue = {
+    url = "https://github.com/spider-gazelle/priority-queue.git";
+    rev = "v1.0.1";
+    sha256 = "1rkppd8win4yalxcvsxikqcq6sw0npdqjajqbj57m78bzlxpyjv6";
+  };
+  sentry = {
+    url = "https://github.com/samueleaton/sentry.git";
+    rev = "cd86128f94567594da9ddff78cc428c697754d88";
+    sha256 = "0sralc92wckmbf825mw8gsds8515qccaip8knkilzi8naap7yn3a";
+  };
+  version_from_shard = {
+    url = "https://github.com/hugopl/version_from_shard.git";
+    rev = "v1.2.4";
+    sha256 = "0y684h29ca4fld5mz9jfvvb3kla87w6daskw4vzaic0qxxj869g8";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 383eba56b826..c5c23b366d5e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13431,6 +13431,8 @@ with pkgs;
 
   crystal2nix = callPackage ../development/compilers/crystal2nix { };
 
+  crystalline = callPackage ../development/tools/crystalline/default.nix { };
+
   icr = callPackage ../development/tools/icr { };
 
   scry = callPackage ../development/tools/scry { };
