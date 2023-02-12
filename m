From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.playwright: set meta.platforms
Date: Sun, 12 Feb 2023 16:57:04 +0000
Message-ID: <215873.c1427079437@nixpkgs.nixlore.dev>
In-Reply-To: <215873@nixpkgs.nixlore.dev>
References: <215873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215873#issuecomment-1427079437
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, this appears to work on the platforms natively:

```diff
--- a/pkgs/development/python-modules/playwright/default.nix
+++ b/pkgs/development/python-modules/playwright/default.nix
@@ -87,7 +87,8 @@ let
       outputHashMode = "recursive";
       outputHashAlgo = "sha256";
       outputHash = {
-        x86_64-darwin = "0z2kww4iby1izkwn6z2ai94y87bkjvwak8awdmjm8sgg00pa9l1a";
+        x86_64-darwin = "08qnb07d93h0rvp72ywan8isl9n0c2027viaymp807aavr3nnfjg";
+        aarch64-darwin = "0gapngcn56h7647hhflww048yl45m0l32c2cidl6hajgk81w25az";
       }.${system} or throwSystem;
     } ''
       export PLAYWRIGHT_BROWSERS_PATH=$out
```

But, it appears there's some detection going on when building `x86_64-darwin` via Rosetta, and it's downloading the `aarch64-darwin`  variants in that case. Trouble is that Hydra is already all `aarch64-darwin` hardware using Rosetta. However, I don't think Hydra builds these passthroughs? If it just needs to work for users, then the above diff is fine.
