From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mousai: init at 0.2.0
Date: Sun, 04 Apr 2021 19:42:46 +0000
Message-ID: <118498.patch.1e4829a7859c@nixpkgs.nixlore.dev>
In-Reply-To: <118498@nixpkgs.nixlore.dev>
References: <118498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118498/commits/1e4829a7859c3f6b8ab90470550e60fdead3795f
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mousai/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/applications/audio/mousai/default.nix b/pkgs/applications/audio/mousai/default.nix
index 87bd51c0eef1..30aed8b3c4d6 100644
--- a/pkgs/applications/audio/mousai/default.nix
+++ b/pkgs/applications/audio/mousai/default.nix
@@ -52,6 +52,14 @@ python3.pkgs.buildPythonApplication rec {
     requests
   ];
 
+  dontWrapGApps = true;
+
+  # defined in gappsWrapperHook
+  wrapPrefixVariables = [ "PYTHONPATH" "LD_LIBRARY_PATH" ];
+  makeWrapperArgs = [
+    "\${gappsWrapperArgs[@]}"
+  ];
+
   preFixup = ''
     wrapPythonPrograms
   '';
