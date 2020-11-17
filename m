From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils postFixup is non-portable
Date: Tue, 17 Nov 2020 16:10:21 +0000
Message-ID: <103978.c729032234@nixpkgs.nixlore.dev>
In-Reply-To: <103978@nixpkgs.nixlore.dev>
References: <103978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103978#issuecomment-729032234
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, for starters... what about someone testing this one?
```diff
--- a/pkgs/development/tools/misc/binutils/default.nix
+++ b/pkgs/development/tools/misc/binutils/default.nix
@@ -19 +19 @@ let
-  reuseLibs = enableShared && withAllTargets;
+  reuseLibs = enableShared && withAllTargets && stdenv.hostPlatform.isLinux;
```
