From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rapid-photo-downloader: 0.9.18 -> 0.9.34
Date: Mon, 23 Jan 2023 00:02:07 +0000
Message-ID: <207166.c1399647236@nixpkgs.nixlore.dev>
In-Reply-To: <207166@nixpkgs.nixlore.dev>
References: <207166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207166#issuecomment-1399647236
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have added a minimal test, as requested, and force-pushed the branch.

I have verified that the test catches startup failures related to `gobject-introspection` and `strictDeps`.

The only change from the previously reviewed state is:

```patch
diff --git a/pkgs/applications/graphics/rapid-photo-downloader/default.nix b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
index 5c99ab3d2cc..706992e2961 100644
--- a/pkgs/applications/graphics/rapid-photo-downloader/default.nix
+++ b/pkgs/applications/graphics/rapid-photo-downloader/default.nix
@@ -28,7 +28,12 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
 
   # Package has no generally usable unit tests.
   # The included doctests expect specific, hardcoded hardware to be present.
-  doCheck = false;
+  # Instead, we just make sure the program runs enough to report its version.
+  checkPhase = ''
+    export XDG_DATA_HOME=$(mktemp -d)
+    export QT_QPA_PLATFORM=offscreen
+    $out/bin/rapid-photo-downloader --detailed-version
+  '';
 
   # NOTE: Without gobject-introspection in buildInputs and strictDeps = false,
   #       launching fails with:
```
