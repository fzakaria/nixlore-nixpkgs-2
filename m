From: "figsoda" <figsoda@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] neovim.tests: add pathDeps
Date: Tue, 27 Dec 2022 21:55:39 +0000
Message-ID: <208029.patch.38a00d052f20@nixpkgs.nixlore.dev>
In-Reply-To: <208029@nixpkgs.nixlore.dev>
References: <208029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208029/commits/38a00d052f20ca75c04f17e774d949be0fd73672
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/tests/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index 9de30f313f12..84d4433bc68a 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -51,6 +51,10 @@ let
 
   nvimAutoDisableWrap = makeNeovimConfig { };
 
+  neovimWithCyan = neovim.override {
+    configure.packages.all.start = [ vimPlugins.nvim-teal-maker ];
+  };
+
   wrapNeovim2 = suffix: config:
     wrapNeovimUnstable neovim-unwrapped (config // {
       extraName = suffix;
@@ -260,4 +264,9 @@ pkgs.recurseIntoAttrs rec {
     export HOME=$TMPDIR
     ${nvim_with_opt_plugin}/bin/nvim -i NONE +quit! -e
   '';
+
+  pathDeps = runTest neovimWithCyan ''
+    export HOME=$(mktemp -d)
+    ${neovimWithCyan}/bin/nvim --headless -ei NONE '+!cyan version' +quit!
+  '';
 }
