From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fishPlugins.bobthefish: init at unstable-2022-08-02
Date: Thu, 09 Mar 2023 20:55:48 +0000
Message-ID: <220384.patch.fe1d5a77200f@nixpkgs.nixlore.dev>
In-Reply-To: <220384@nixpkgs.nixlore.dev>
References: <220384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220384/commits/fe1d5a77200f71018a78008a1f8f36e9526a3b07
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/shells/fish/plugins/bobthefish.nix | 23 +++++++++++++++++++++++
 pkgs/shells/fish/plugins/default.nix    |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/bobthefish.nix

diff --git a/pkgs/shells/fish/plugins/bobthefish.nix b/pkgs/shells/fish/plugins/bobthefish.nix
new file mode 100644
index 000000000000..e39f61985348
--- /dev/null
+++ b/pkgs/shells/fish/plugins/bobthefish.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildFishPlugin
+, fetchFromGitHub
+,
+}:
+buildFishPlugin rec {
+  pname = "bobthefish";
+  version = "unstable-2022-08-02";
+
+  src = fetchFromGitHub {
+    owner = "oh-my-fish";
+    repo = "theme-bobthefish";
+    rev = "2dcfcab653ae69ae95ab57217fe64c97ae05d8de";
+    sha256 = "sha256-jBbm0wTNZ7jSoGFxRkTz96QHpc5ViAw9RGsRBkCQEIU=";
+  };
+
+  meta = with lib; {
+    description = "A Powerline-style, Git-aware fish theme optimized for awesome";
+    homepage = "https://github.com/oh-my-fish/theme-bobthefish";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index b367c521170f..87e527107dbd 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -3,6 +3,8 @@
 lib.makeScope newScope (self: with self; {
   autopair = callPackage ./autopair.nix { };
 
+  bobthefish = callPackage ./bobthefish.nix { };
+
   buildFishPlugin = callPackage ./build-fish-plugin.nix { };
 
   colored-man-pages = callPackage ./colored-man-pages.nix { };
