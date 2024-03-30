From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Sat, 30 Mar 2024 16:02:47 +0000
Message-ID: <256956.c2028181177@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-2028181177
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was not able to figure out _why_ the build path for `swift-backtrace` in the `cmake_install.cmake` file was off in the first place, but I do seem to have gotten past the problem (though my confidence in this being a solution rather than a smoke screen is not high) with the following patch:
```diff
diff --git a/pkgs/development/compilers/swift/compiler/default.nix b/pkgs/development/compilers/swift/compiler/default.nix
index 38c40106388b..c56edcbbeaef 100644
--- a/pkgs/development/compilers/swift/compiler/default.nix
+++ b/pkgs/development/compilers/swift/compiler/default.nix
@@ -519,6 +519,9 @@ in stdenv.mkDerivation {
     mv llvm/bin/clang-16{-unwrapped,}
     mv swift/bin/swift-frontend{-unwrapped,}
 
+    substituteInPlace swift/stdlib/public/libexec/swift-backtrace/cmake_install.cmake \
+      --replace "./libexec/swift/macosx/swift-backtrace" "stdlib/public/libexec/swift-backtrace/OSX/x86_64"
+
     mkdir $out $lib
 
     # Install clang binaries only. We hide these with the wrapper, so they are

```

This patch is clearly specific to my macos x86_64 system, but it could easily be generalized if it was even the right path to take. I more just wanted to post this finding in case it helped unblock others. I am going to keep trying to get farther in the meantime (I did hit another failure later on in the process, but nothing that looks too mysterious yet).

[EDIT] the next issue was missing the `CryptoKit` library. I tried simply adding it to build inputs which did not fix the error and that's when I ran out of time for now.
