From: "AusCyber" <willp@outlook.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: add libstdc++.so.6 dep for tree-sitter
Date: Sun, 28 Nov 2021 05:41:43 +0000
Message-ID: <147658.patch.e326a9bd9e06@nixpkgs.nixlore.dev>
In-Reply-To: <147658@nixpkgs.nixlore.dev>
References: <147658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147658/commits/e326a9bd9e06b348284cb8b77ab30ff956f74343
X-GitHub-Login: auscyber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/neovim/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/neovim/default.nix b/pkgs/applications/editors/neovim/default.nix
index 6a55e7c8e396..efbaed21d7c9 100644
--- a/pkgs/applications/editors/neovim/default.nix
+++ b/pkgs/applications/editors/neovim/default.nix
@@ -6,7 +6,7 @@
 , glibcLocales ? null, procps ? null
 
 # now defaults to false because some tests can be flaky (clipboard etc)
-, doCheck ? false
+, doCheck ? false, link-lstdcpp ? false
 , nodejs ? null, fish ? null, python3 ? null
 }:
 
@@ -113,6 +113,8 @@ in
       substituteInPlace src/nvim/CMakeLists.txt --replace "    util" ""
     '';
 
+    NIX_LDFLAGS = optional link-lstdcpp [ "-lstdc++"];
+
     # export PATH=$PWD/build/bin:${PATH}
     shellHook=''
       export VIMRUNTIME=$PWD/runtime
