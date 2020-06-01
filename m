From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runit: Add Darwin Compatibility
Date: Mon, 01 Jun 2020 21:51:57 +0000
Message-ID: <89330.c637133321@nixpkgs.nixlore.dev>
In-Reply-To: <89330@nixpkgs.nixlore.dev>
References: <89330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89330#issuecomment-637133321
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to be having an issue testing a sandboxed build. @ggreif would you be able to lend me some advice here?

When attempting a sandboxed build, the following is spat out:

```
unpacking sources
unpacking source archive /nix/store/2bi81qrzy9xrr87r2bdfw0p6c6f3bk7s-runit-2.1.2.tar.gz
dyld: Library not loaded: @rpath/CoreFoundation.framework/Versions/A/CoreFoundation
  Referenced from: /nix/store/klnm6f690d1raflbpvcr4y8nrp2hzn3p-gettext-0.20.1/lib/libintl.8.dylib
  Reason: no suitable image found.  Did find:
        /System/Library/Frameworks/CoreFoundation.framework/Versions/A/CoreFoundation: file system sandbox blocked stat()
/nix/store/yd7798v1xb0hf07jrs3y5ypjj37nnylg-stdenv-darwin/setup: line 840: 53314 Abort trap: 6           tar xf "$fn"
do not know how to unpack source archive /nix/store/2bi81qrzy9xrr87r2bdfw0p6c6f3bk7s-runit-2.1.2.tar.gz
builder for '/nix/store/p6qymqvf5r23s4ai0zny6illcrmvhgli-runit-2.1.2.drv' failed with exit code 1
error: build of '/nix/store/p6qymqvf5r23s4ai0zny6illcrmvhgli-runit-2.1.2.drv' failed
```

I'm not sure if it means I need to add `CoreFoundation` as a build input, or if my install is broken, or if I need something like `__impureHostDeps` (#67166)
