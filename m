From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: platformio depends on <= starlette 0.21.0, but attempts to build with Nixpkgs's 0.23.0
Date: Sat, 21 Jan 2023 00:25:42 +0000
Message-ID: <211707.c1399098311@nixpkgs.nixlore.dev>
In-Reply-To: <211707@nixpkgs.nixlore.dev>
References: <211707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211707#issuecomment-1399098311
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's my workaround to get it to build again:

```diff
diff --git a/pkgs/development/embedded/platformio/core.nix b/pkgs/development/embedded/platformio/core.nix
index a9b6e156b87..1d5cd60022f 100644
--- a/pkgs/development/embedded/platformio/core.nix
+++ b/pkgs/development/embedded/platformio/core.nix
@@ -42,7 +42,18 @@ with python3.pkgs; buildPythonApplication rec {
     requests
     semantic-version
     spdx-license-list-data.json
-    starlette
+    (starlette.overrideAttrs
+      (old: rec {
+        version = "0.21.0";
+        src = fetchPypi {
+          pname = "starlette";
+          inherit version;
+          hash = "sha256-sbUjBe6PfPxIzeODSW98EauJfNcRKzPZmLExfcjvkCc=";
+        };
+        postPatch = "";
+        doCheck = false;
+        doInstallCheck = false;
+      }))
     tabulate
     uvicorn
     wsproto
```
