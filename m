From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Thu, 29 Jun 2023 22:22:55 +0000
Message-ID: <240433.rc1247226796@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1246816022@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1246816022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1247226796
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch b/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch
> @@ -0,0 +1,157 @@
> [...]
> +                 Base.subproj/module.modulemap
> +               PRIVATE_HEADERS
> +@@ -129,8 +131,8 @@
> +                 Base.subproj/CFByteOrder.h
> +                 Base.subproj/CFUUID.h
> +                 Base.subproj/CFUtilities.h
> +-                Base.subproj/SwiftRuntime/CoreFoundation.h
> ++                Base.subproj/CoreFoundation.h

Sure. The SwiftRuntime header is for building with the Swift runtime. We need the header for using as a replacement for CoreFoundation. Using the Swift Runtime header results in inscrutable linker errors due to missing symbols.
