From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tbb: Split into tbb_2020_3 and tbb_2021_8
Date: Wed, 01 Mar 2023 06:31:23 +0000
Message-ID: <217585.rc1121214533@nixpkgs.nixlore.dev>
In-Reply-To: <217585.patch.cc541cb750a3@nixpkgs.nixlore.dev>
References: <217585@nixpkgs.nixlore.dev> <217585.patch.cc541cb750a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217585#discussion_r1121214533
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tbb/2020_3.nix b/pkgs/development/libraries/tbb/2020_3.nix
> @@ -0,0 +1,104 @@
> [...]
> +      expressing parallelism in a C++ program. It is a library that helps you
> +      take advantage of multi-core processor performance without having to be a
> +      threading expert. Intel TBB is not just a threads-replacement library. It
> +      represents a higher-level, task-based parallelism that abstracts platform
> +      details and threading mechanisms for scalability and performance.
> +    '';
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [ thoughtpolice tmarkus ];

I diffed manually previous version with the current one and got this diff:

```diff
--- default_.nix        2023-03-01 06:26:50.468888240 +0000
+++ 2020_3.nix  2023-03-01 06:27:05.133114732 +0000
@@ -47,9 +47,9 @@
     })
   ];

-  nativeBuildInputs = lib.optionals stdenv.isDarwin [
+  nativeBuildInputs = (lib.optionals stdenv.isDarwin [
     fixDarwinDylibNames
-  ];
+  ]);

   makeFlags = lib.optionals stdenv.cc.isClang [
     "compiler=clang"
@@ -58,8 +58,6 @@
     else if stdenv.hostPlatform.isx86_64 then "arch=intel64"
     else throw "Unsupported cross architecture"));

-  enableParallelBuilding = true;
-
   installPhase = ''
     runHook preInstall

@@ -101,6 +99,6 @@
       details and threading mechanisms for scalability and performance.
     '';
     platforms = platforms.unix;
-    maintainers = with maintainers; [ thoughtpolice ];
+    maintainers = with maintainers; [ thoughtpolice tmarkus ];
   };
 }
```

A few questions:
1. Why is it not just a copy of the previous file? `maintainers` change sounds reasonable (except that it does not specify you, but `tmarkus`, is it intentional?).
2. Disabling build parallelism by dropping `enableParallelBuilding` is unexpected. Can you clarify why you need to disable it? I think it's also the only change that causes many rebuilds to happen.
3. Adding seemingly superfluous braces around `nativeBuildInputs` looks redundant as well.
