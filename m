From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] huggingface-hub: 0.0.18 -> 0.1.1
Date: Mon, 08 Nov 2021 18:47:19 +0000
Message-ID: <144886.c963465825@nixpkgs.nixlore.dev>
In-Reply-To: <144886@nixpkgs.nixlore.dev>
References: <144886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144886#issuecomment-963465825
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like upstream changed from `ruamel-yaml` to `pyyaml`:

```diff
diff --git a/pkgs/development/python-modules/huggingface-hub/default.nix b/pkgs/development/python-modules/huggingface-hub/default.nix
index a2afa52f53f..844171d4df7 100644
--- a/pkgs/development/python-modules/huggingface-hub/default.nix
+++ b/pkgs/development/python-modules/huggingface-hub/default.nix
@@ -6,7 +6,7 @@
 , importlib-metadata
 , packaging
 , requests
-, ruamel-yaml
+, pyyaml
 , tqdm
 , typing-extensions
 }:
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     filelock
     requests
-    ruamel-yaml
+    pyyaml
     tqdm
     typing-extensions
   ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
```

Related PR: https://github.com/huggingface/huggingface_hub/pull/390
