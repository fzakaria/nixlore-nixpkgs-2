From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Sat, 23 Jan 2021 18:29:20 +0000
Message-ID: <105026.c766157037@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-766157037
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cmake doesn't build after the latest force push:

```
[ 84%] Building CXX object Source/CMakeFiles/CMakeLib.dir/cmGlobalXCodeGenerator.cxx.o
/tmp/nix-build-cmake-boot-3.19.3.drv-0/cmake-3.19.3/Source/cmGlobalXCodeGenerator.cxx:3155:5: error: unknown type name 'CFUUIDRef'
    CFUUIDRef uuid = CFUUIDCreate(kCFAllocatorDefault);
    ^
/tmp/nix-build-cmake-boot-3.19.3.drv-0/cmake-3.19.3/Source/cmGlobalXCodeGenerator.cxx:3155:35: error: use of undeclared identifier 'kCFAllocatorDefault'
    CFUUIDRef uuid = CFUUIDCreate(kCFAllocatorDefault);
                                  ^
/tmp/nix-build-cmake-boot-3.19.3.drv-0/cmake-3.19.3/Source/cmGlobalXCodeGenerator.cxx:3156:5: error: unknown type name 'CFStringRef'
    CFStringRef s = CFUUIDCreateString(kCFAllocatorDefault, uuid);
    ^
/tmp/nix-build-cmake-boot-3.19.3.drv-0/cmake-3.19.3/Source/cmGlobalXCodeGenerator.cxx:3156:40: error: use of undeclared identifier 'kCFAllocatorDefault'
    CFStringRef s = CFUUIDCreateString(kCFAllocatorDefault, uuid);
                                       ^
/tmp/nix-build-cmake-boot-3.19.3.drv-0/cmake-3.19.3/Source/cmGlobalXCodeGenerator.cxx:3157:49: error: use of undeclared identifier 'kCFStringEncodingUTF8'
    CFStringGetCString(s, cUuid, sizeof(cUuid), kCFStringEncodingUTF8);
                                                ^
5 errors generated.
make[2]: *** [Source/CMakeFiles/CMakeLib.dir/build.make:3969: Source/CMakeFiles/CMakeLib.dir/cmGlobalXCodeGenerator.cxx.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2384: Source/CMakeFiles/CMakeLib.dir/all] Error 2
make: *** [Makefile:182: all] Error 2
```

Downgrading it to the previous release by reverting 74c652e023e755def47eaf5395f1142b3c973417 fixes the issue.

I think the issue comes from this PR in cmake: https://gitlab.kitware.com/cmake/cmake/-/merge_requests/5671
