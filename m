From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: Enable PIE by default
Date: Mon, 03 Jun 2024 21:45:21 +0000
Message-ID: <252310.c2146179569@nixpkgs.nixlore.dev>
In-Reply-To: <252310@nixpkgs.nixlore.dev>
References: <252310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252310#issuecomment-2146179569
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Out of curiosity, I made a quick patch to add `pie` to `pkgsExtraHardening` and built up to some Go binaries with it. It looks like they are now picking the flags correctly and I did not encountered any issue.

Should we start by doing that to make it a bit easier to start playing with `pie` with limited risks?

```diff
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 390aa36db03b..3f01c235ce9c 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -293,7 +293,12 @@ let
           stdenv = super'.withDefaultHardeningFlags (
             super'.stdenv.cc.defaultHardeningFlags ++ [
               "trivialautovarinit"
-            ]
+            ] ++ lib.optionals (with super'.stdenv;
+              # Always enable PIE except when using musl for:
+              #    - static aarch64, where compilation works, but produces segfaulting dynamically linked binaries.
+              #    - static armv7l, where compilation fails.
+              !(targetPlatform.libc == "musl" && targetPlatform.isAarch && targetPlatform.isStatic)
+            ) [ "pie" ]
           ) super'.stdenv;
         })
       ] ++ overlays;
```
