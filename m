From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideAttrs on kernel derivation loses passthru values
Date: Sun, 31 Jan 2021 23:27:44 +0000
Message-ID: <111504.c770471064@nixpkgs.nixlore.dev>
In-Reply-To: <111504@nixpkgs.nixlore.dev>
References: <111504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111504#issuecomment-770471064
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Haven't tested this properly, but
```diff
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index dd3050a93ee..a90245b8a91 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -186,4 +186,6 @@ let
     passthru = kernel.passthru // (removeAttrs passthru [ "passthru" ]);
   };
 
-in lib.extendDerivation true passthru kernel
+in kernel.overrideAttrs (old: {
+  passthru = old.passthru // passthru;
+})
```

works

We wouldn't have these kinds of problems if some generic override interface like https://github.com/NixOS/rfcs/pull/67#issuecomment-747822045 existed
