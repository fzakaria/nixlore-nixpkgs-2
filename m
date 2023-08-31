From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pygobject: don't propagate cairo dev dependencies
Date: Thu, 31 Aug 2023 20:31:50 +0000
Message-ID: <252613.c1701741125@nixpkgs.nixlore.dev>
In-Reply-To: <252613@nixpkgs.nixlore.dev>
References: <252613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252613#issuecomment-1701741125
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This
```diff
diff --git a/pkgs/applications/version-management/meld/default.nix b/pkgs/applications/version-management/meld/default.nix
index 224efe8c1ac2..5c7ca1336baf 100644
--- a/pkgs/applications/version-management/meld/default.nix
+++ b/pkgs/applications/version-management/meld/default.nix
@@ -48,8 +48,8 @@ python3.pkgs.buildPythonApplication rec {
   ];

   propagatedBuildInputs = with python3.pkgs; [
-    pygobject3
-    pycairo
+    pygobject3.out
+    pycairo.out
   ];

   postPatch = ''
```

would be better

It was definitely a big mistake to use `propagatedBuildInputs` for python deps because it chooses the `dev` output https://github.com/NixOS/nixpkgs/pull/102613
