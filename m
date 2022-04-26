From: "Matthieu Coudron" <mcoudron@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wip
Date: Tue, 26 Apr 2022 22:54:50 +0000
Message-ID: <170533.patch.96af6c9755b0@nixpkgs.nixlore.dev>
In-Reply-To: <170533@nixpkgs.nixlore.dev>
References: <170533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170533/commits/96af6c9755b000c0e682934d3b101cce900de5c1
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/tests.nix b/pkgs/applications/editors/neovim/tests.nix
index 0011867e3746..be022561ff1c 100644
--- a/pkgs/applications/editors/neovim/tests.nix
+++ b/pkgs/applications/editors/neovim/tests.nix
@@ -74,7 +74,11 @@ rec {
 
   ### neovim tests
   ##################
-  nvim_with_plugins = wrapNeovim2 "-with-plugins" nvimConfNix;
+  # runTest
+  nvim_with_plugins = runTest (wrapNeovim2 "-with-plugins" nvimConfNix) ''
+
+    echo "hello world"
+  '';
 
   nvim_via_override = neovim.override {
     extraName = "-via-override";
