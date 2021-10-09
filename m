From: "Vanilla" <osu_Vanilla@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.replay: init at 1.2.0
Date: Sat, 09 Oct 2021 02:46:14 +0000
Message-ID: <141065.patch.1885b92dfb45@nixpkgs.nixlore.dev>
In-Reply-To: <141065@nixpkgs.nixlore.dev>
References: <141065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141065/commits/1885b92dfb450ff123849cc6f4ce9acb35b10329
X-GitHub-Login: VergeDX
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/default.nix |  1 +
 pkgs/shells/fish/plugins/replay.nix  | 24 ++++++++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/replay.nix

diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index ab244d282ec6..39ba6029b769 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -23,4 +23,5 @@ lib.makeScope newScope (self: with self; {
 
   pure = callPackage ./pure.nix { };
 
+  replay = callPackage ./replay.nix { };
 })
diff --git a/pkgs/shells/fish/plugins/replay.nix b/pkgs/shells/fish/plugins/replay.nix
new file mode 100644
index 000000000000..aed20bf6a6ac
--- /dev/null
+++ b/pkgs/shells/fish/plugins/replay.nix
@@ -0,0 +1,24 @@
+{ lib, buildFishPlugin, fetchFromGitHub, fishtape }:
+
+buildFishPlugin rec {
+  pname = "replay";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "jorgebucaran";
+    repo = "replay.fish";
+    rev = version;
+    sha256 = "sha256-Q/9YVdiRSJw1SdcfQv2h7Lj6EyFustRk+kmh1eRRQ6k=";
+  };
+
+  checkPlugins = [ fishtape ];
+  checkFunctionDirs = [ "functions" ];
+  checkPhase = "fishtape tests/*.fish";
+
+  meta = with lib; {
+    description = "Run Bash commands replaying changes in Fish";
+    homepage = "https://github.com/jorgebucaran/replay.fish";
+    license = licenses.mit;
+    maintainers = with maintainers; [ vanilla ];
+  };
+}
