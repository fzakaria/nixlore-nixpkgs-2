From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc13, gccgo13, gfortran13, gnat13: init at 13.1.0
Date: Fri, 28 Apr 2023 01:14:53 +0000
Message-ID: <228388.c1526844361@nixpkgs.nixlore.dev>
In-Reply-To: <228388@nixpkgs.nixlore.dev>
References: <228388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228388#issuecomment-1526844361
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that `gcc12`-based-`stdenv` can't seem to build a `gcc13`-based `crossStageStatic`.

But `gcc13`-based-`stdenv` can!

```
$ nix build -f . -L pkgsCross.aarch64-multiplatform.gcc
```

With:

```patch
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 03146ca2734c..1138e6f9e5fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14707,7 +14707,7 @@ with pkgs;
   inherit (let
       num =
         if (with stdenv.targetPlatform; isVc4 || libc == "relibc") then 6
-        else 12;
+        else 13;
       numS = toString num;
     in {
       gcc = pkgs.${"gcc${numS}"};
```

Very odd.  Our `bootstrapFiles` (`gcc12`, I think?) can build `xgcc13` but it can't build `crossStageStatic.gcc13`.
