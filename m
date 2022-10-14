From: "toastal" <561087+toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Reinstate the postPath
Date: Fri, 14 Oct 2022 07:25:31 +0000
Message-ID: <195927.patch.c8869d1377f3@nixpkgs.nixlore.dev>
In-Reply-To: <195927@nixpkgs.nixlore.dev>
References: <195927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195927/commits/c8869d1377f389f33647572a85f09c510f0e0cf3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda thanks

Co-authored-by: figsoda <figsoda@pm.me>
---
 pkgs/applications/editors/vim/plugins/overrides.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index d06454aec879..d821dea94917 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -472,7 +472,12 @@ self: super: {
   });
 
   himalaya-vim = super.himalaya-vim.overrideAttrs (old: {
-    dependencies = with self; [ himalaya ];
+    postPatch = ''
+      substituteInPlace plugin/himalaya.vim \
+        --replace "if !executable('himalaya')" "if v:false"
+      substituteInPlace autoload/himalaya/request.vim \
+        --replace "'himalaya" "'${himalaya}/bin/himalaya"
+    '';
   });
 
   jedi-vim = super.jedi-vim.overrideAttrs (old: {
