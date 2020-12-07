From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bintools-wrapper change causes builds to fail on darwin - ld: Assertion failed
Date: Mon, 07 Dec 2020 13:42:12 +0000
Message-ID: <105573.c739925766@nixpkgs.nixlore.dev>
In-Reply-To: <105573@nixpkgs.nixlore.dev>
References: <105573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105573#issuecomment-739925766
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assumption with the bintools-wrapper change seems to be that clang will add a `-macosx_min_version` parameter for the linker automatically. But, what happens if it does not do that, or if the build itself adds a `-mmacosx-min-version` already - just as libmodplug does?

For libmodplug, it fixes the build when we remove the linker flags: https://github.com/NixOS/nixpkgs/commit/e2f0da234734ce637d8a5b7366aaa258abf9cb67

```
--- a/configure	2020-12-07 14:12:35.422830927 +0100
+++ b/configure	2020-12-07 14:20:22.479538391 +0100
@@ -16731,8 +16731,8 @@
 # require 10.5+ for osx/x86_64 builds
 case "$host" in
 	x86_64-*-darwin*)
-		CXXFLAGS="$CXXFLAGS -mmacosx-version-min=10.5"
-		LDFLAGS="$LDFLAGS -mmacosx-version-min=10.5" ;;
+		#CXXFLAGS="$CXXFLAGS -mmacosx-version-min=10.5"
+		#LDFLAGS="$LDFLAGS -mmacosx-version-min=10.5" ;;
 esac

 # symbol visibility
```
see [successful build](https://github.com/avdv/nixpkgs/runs/1510899487?check_suite_focus=true)

I have no idea why this happens; is 10.5 just too old for the cctools / sdk combo?
