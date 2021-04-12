From: "Sumner Evans" <me@sumnerevans.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sublime-music: use poetry-core
Date: Mon, 12 Apr 2021 04:00:37 +0000
Message-ID: <119204.patch.46548fdf6a03@nixpkgs.nixlore.dev>
In-Reply-To: <119204@nixpkgs.nixlore.dev>
References: <119204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119204/commits/46548fdf6a03cc6ab4b3c5e87514760ed7254566
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulling in the patch from https://gitlab.com/sublime-music/sublime-music/-/merge_requests/60
to use poetry-core instead of poetry
---
 pkgs/applications/audio/sublime-music/default.nix | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/sublime-music/default.nix b/pkgs/applications/audio/sublime-music/default.nix
index 7e59aaeadda8..15963faf06b4 100644
--- a/pkgs/applications/audio/sublime-music/default.nix
+++ b/pkgs/applications/audio/sublime-music/default.nix
@@ -1,4 +1,5 @@
 { fetchFromGitLab
+, fetchpatch
 , lib
 , python3Packages
 , gobject-introspection
@@ -25,9 +26,19 @@ python3Packages.buildPythonApplication rec {
     sha256 = "sha256-r4Tn/7CGDny8Aa4kF4PM5ZKMYthMJ7801X3zPdvXh4Q=";
   };
 
+  patches = [
+    # Switch to poetry-core:
+    # https://gitlab.com/sublime-music/sublime-music/-/merge_requests/60
+    (fetchpatch {
+      name = "use-poetry-core.patch";
+      url = "https://gitlab.com/sublime-music/sublime-music/-/commit/9b0af19dbdfdcc5a0fa23e73bb34c7135a8c2855.patch";
+      sha256 = "sha256-cXG0RvrnBpme6yKWM0nfqMqoK0qPT6spflJ9AaaslVg=";
+    })
+  ];
+
   nativeBuildInputs = [
     gobject-introspection
-    python3Packages.poetry
+    python3Packages.poetry-core
     wrapGAppsHook
   ];
 
