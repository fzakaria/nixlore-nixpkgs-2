From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc 8.x: fix cross compilation to windows
Date: Mon, 02 Aug 2021 20:06:43 +0000
Message-ID: <132199.rc681238099@nixpkgs.nixlore.dev>
In-Reply-To: <132199.rc680348913@nixpkgs.nixlore.dev>
References: <132199@nixpkgs.nixlore.dev> <132199.rc680348913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132199#discussion_r681238099
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.10.4.nix b/pkgs/development/compilers/ghc/8.10.4.nix
> @@ -105,6 +105,8 @@ let
>      GhcRtsHcOpts += -fPIC
>    '' + lib.optionalString targetPlatform.useAndroidPrebuilt ''
>      EXTRA_CC_OPTS += -std=gnu99
> +  '' + lib.optionalString targetPlatform.isWindows ''
> +    SplitSections = NO

```diff
-    SplitSections = NO
+    EXTRA_CC_OPTS += -Wa,-mbig-obj
```
yields same error
