From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.sphinx-external-toc: Mark as broken
Date: Sat, 20 Aug 2022 23:22:11 +0000
Message-ID: <187402.c1221424885@nixpkgs.nixlore.dev>
In-Reply-To: <187402@nixpkgs.nixlore.dev>
References: <187402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187402#issuecomment-1221424885
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about
```diff
diff --git a/pkgs/development/python-modules/sphinx-external-toc/default.nix b/pkgs/development/python-modules/sphinx-external-toc/default.nix
index 009e4ef9c841..bc0ecff5603f 100644
--- a/pkgs/development/python-modules/sphinx-external-toc/default.nix
+++ b/pkgs/development/python-modules/sphinx-external-toc/default.nix
@@ -22,6 +22,11 @@
     sha256 = "73198636ada4b4f72f69c7bab09f0e4ce84978056dc5afa9ee51d287bec0a8ef";
   };

+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace "sphinx>=3,<5" "sphinx>=3"
+  '';
+
   nativeBuildInputs = [ flit-core ];

   propagatedBuildInputs = [
```
