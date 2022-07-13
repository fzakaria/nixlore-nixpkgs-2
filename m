From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build gnumake with guile Support
Date: Wed, 13 Jul 2022 22:27:34 +0000
Message-ID: <181188.c1183744006@nixpkgs.nixlore.dev>
In-Reply-To: <181188@nixpkgs.nixlore.dev>
References: <181188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181188#issuecomment-1183744006
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1 year ago at 7c6cfb041b8a15bd77a5bf42a9cc499d9f24add5 it still worked. Bisect points at cb955555df9bfff95f8a417927f6aca265da37ee `libffi: Run test suite`. 

The following workaround restore `gnumake`'s override:

```diff
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -3,7 +3,7 @@

   # test suite depends on dejagnu which cannot be used during bootstrapping
   # dejagnu also requires tcl which can't be built statically at the moment
-, doCheck ? !(stdenv.hostPlatform.isStatic)
+, doCheck ? false
 , dejagnu
 }:
```

/cc @zhaofengli
