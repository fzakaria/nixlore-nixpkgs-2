From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Thu, 29 Jun 2023 22:19:52 +0000
Message-ID: <240433.rc1247225314@nixpkgs.nixlore.dev>
In-Reply-To: <240433.rc1246803480@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.rc1246803480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1247225314
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch b/pkgs/os-specific/darwin/swift-corelibs/0004-Use-nixpkgs-icu.patch
> @@ -0,0 +1,157 @@
> [...]
> ++                      "LINKER:-sectcreate,__UNICODE,__properties,../CharacterSets/CFUniCharPropertyDatabase.data"
> ++                      "LINKER:-sectcreate,__UNICODE,__data,../CharacterSets/CFUnicodeData-L.mapping"
> ++                      "LINKER:-segprot,__UNICODE,r,r"
> ++                      "LINKER:-current_version,1454.90.0"
> ++                      "LINKER:-compatibility_version,150.0.0"
> ++                      "LINKER:-init,___CFInitialize")
> ++  set(CMAKE_SHARED_LIBRARY_PREFIX "")
> ++  set(CMAKE_SHARED_LIBRARY_SUFFIX "")

Sure. They’re necessary because otherwise cmake will build `libCoreFoundation.dylib` instead of just `CoreFoundation. I can add that as a comment.
