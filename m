From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RLS hangs during install
Date: Mon, 20 Jul 2020 19:35:33 +0000
Message-ID: <93499.c661291546@nixpkgs.nixlore.dev>
In-Reply-To: <93499@nixpkgs.nixlore.dev>
References: <93499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93499#issuecomment-661291546
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this was broken by #91689

There is a mistake in the PR: it moves the checkPhase to installCheckPhase but still sets `doCheck = true;` instead of `doInstallCheck = true;`

If I fix this, 
```diff
diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 9e9f2cb4e3b..211bd0062a2 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -210,7 +210,7 @@ stdenv.mkDerivation (args // {
     ${stdenv.lib.optionalString (buildAndTestSubdir != null) "popd"}
   '');
 
-  doCheck = args.doCheck or true;
+  doInstallCheck = args.doCheck or true;
 
   strictDeps = true;
 
```
then nix-du also exhibits the same behavior as what you saw for rls.
I presume the problem is general, then. That's all I have time to investigate for now.

cc @flakebi @zowok
