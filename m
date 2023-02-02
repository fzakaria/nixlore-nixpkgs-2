From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Make gprbuild build on Darwin
Date: Thu, 02 Feb 2023 18:10:16 +0000
Message-ID: <211526.c1414160704@nixpkgs.nixlore.dev>
In-Reply-To: <211526@nixpkgs.nixlore.dev>
References: <211526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211526#issuecomment-1414160704
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Another thing is, that it seems to be possible to build `gprbuild` on macOS (I think there are even prebuilt binaries), so maybe something else is wrong?

With the current master yes we can build gprbuild but it can't run:
```
$ /nix/store/b3n6r92f3c2cn9gjmxw31plvq0zdszqc-gprbuild-23.0.0/bin/gprbuild
dyld[3732]: Library not loaded: @rpath/libgpr.dylib
  Referenced from: <no uuid> /nix/store/b3n6r92f3c2cn9gjmxw31plvq0zdszqc-gprbuild-23.0.0/bin/gprbuild
  Reason: tried: '/nix/store//gpr/lib/production/relocatable/libgpr.dylib' (no such file),
  ```
rpath has bad value `/nix/store/b3n6r92f3c2cn9gjmxw31plvq0zdszqc-gprbuild-23.0.0/lib/libgpr.dylib` exists. the issue might be visible on linux with .so instead try to build `gnatcoll-core` with current master. @sternenseemann
