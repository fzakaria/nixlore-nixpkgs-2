From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Tue, 04 May 2021 01:57:51 +0000
Message-ID: <92708.c831641086@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-831641086
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is missing some fixup, the darwin dynamic library referring to dependencies in the temporary build directories rather than their final store paths:

```
Load command 24
          cmd LC_LOAD_DYLIB
      cmdsize 96
         name /private/tmp/nix-build-jxrlib-1.1.drv-0/source/build/libjpegxr.dylib (offset 24)
   time stamp 2 Thu Jan  1 10:00:02 1970
      current version 0.0.0
compatibility version 0.0.0
Load command 25
          cmd LC_LOAD_DYLIB
      cmdsize 96
         name /private/tmp/nix-build-jxrlib-1.1.drv-0/source/build/libjxrglue.dylib (offset 24)
   time stamp 2 Thu Jan  1 10:00:02 1970
      current version 0.0.0
compatibility version 0.0.0
```
