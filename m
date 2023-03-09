From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fishPlugins.bobthefisher: init at unstable-2023-03-09
Date: Thu, 09 Mar 2023 20:55:49 +0000
Message-ID: <220384.patch.48eb49b8ba5b@nixpkgs.nixlore.dev>
In-Reply-To: <220384@nixpkgs.nixlore.dev>
References: <220384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220384/commits/48eb49b8ba5b004db34c826f28692c2041367d3e
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/shells/fish/plugins/bobthefisher.nix | 23 +++++++++++++++++++++++
 pkgs/shells/fish/plugins/default.nix      |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/shells/fish/plugins/bobthefisher.nix

diff --git a/pkgs/shells/fish/plugins/bobthefisher.nix b/pkgs/shells/fish/plugins/bobthefisher.nix
new file mode 100644
index 000000000000..1930890d4dea
--- /dev/null
+++ b/pkgs/shells/fish/plugins/bobthefisher.nix
@@ -0,0 +1,23 @@
+{ lib
+, buildFishPlugin
+, fetchFromGitHub
+,
+}:
+buildFishPlugin rec {
+  pname = "bobthefisher";
+  version = "unstable-2023-03-09";
+
+  src = fetchFromGitHub {
+    owner = "Scrumplex";
+    repo = "bobthefisher";
+    rev = "6528033a2c9ca90611d04b6a4afd2131b9495cdc";
+    sha256 = "sha256-UDoSMFKtd6ur10guqJlkpA0YSCBv45FR5QKJqdXZWgw=";
+  };
+
+  meta = with lib; {
+    description = "A Powerline-style, Git-aware fish theme optimized for awesome (fork of bobthefish)";
+    homepage = "https://github.com/Scrumplex/bobthefisher";
+    license = licenses.mit;
+    maintainers = with maintainers; [ Scrumplex ];
+  };
+}
diff --git a/pkgs/shells/fish/plugins/default.nix b/pkgs/shells/fish/plugins/default.nix
index 87e527107dbd..e25856672e3e 100644
--- a/pkgs/shells/fish/plugins/default.nix
+++ b/pkgs/shells/fish/plugins/default.nix
@@ -5,6 +5,8 @@ lib.makeScope newScope (self: with self; {
 
   bobthefish = callPackage ./bobthefish.nix { };
 
+  bobthefisher = callPackage ./bobthefisher.nix { };
+
   buildFishPlugin = callPackage ./build-fish-plugin.nix { };
 
   colored-man-pages = callPackage ./colored-man-pages.nix { };
