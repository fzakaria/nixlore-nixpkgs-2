From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] swift: 5.8 -> 5.9.2
Date: Sun, 14 Jan 2024 20:27:31 +0000
Message-ID: <256956.c1891063661@nixpkgs.nixlore.dev>
In-Reply-To: <256956@nixpkgs.nixlore.dev>
References: <256956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256956#issuecomment-1891063661
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated this to Swift 5.9.2.

Whatever issue I was having that was causing the compiler to segfault seems to have been fixed between 3.9 and 3.9.2.

> I have not had time to look at this at all yet, but figured I would jot down a note that I hit the following error building on x86_64-darwin:

This cuts off the actual error, but I got a similar end-of-log on Linux which was caused by the wrapper changes in this PR. That should be fixed now.

Haven't yet tested Darwin again, though.

Now fighting a weird issue in swift-format:

```
error: 'swift-argument-parser': Invalid manifest (compiled with: ["/nix/store/w9rwhbbrckjv1xhha5f278b782py2cj6-swift-wrapper-5.9.2/bin/swiftc", "-vfsoverlay", "/build/TemporaryDirectory.HCMalP/vfs.yaml", "-L", "/nix/store/az7zdncpcpj1hzfrgv4yzhyfsgd479z9-swiftpm-5.9.2/lib/swift/pm/ManifestAPI", "-lPackageDescription", "-Xlinker", "-rpath", "-Xlinker", "/nix/store/az7zdncpcpj1hzfrgv4yzhyfsgd479z9-swiftpm-5.9.2/lib/swift/pm/ManifestAPI", "-swift-version", "5", "-I", "/nix/store/az7zdncpcpj1hzfrgv4yzhyfsgd479z9-swiftpm-5.9.2/lib/swift/pm/ManifestAPI", "-package-description-version", "5.8.0", "/build/source/.build/checkouts/swift-argument-parser/Package@swift-5.8.swift", "-Xfrontend", "-disable-implicit-concurrency-module-import", "-Xfrontend", "-disable-implicit-string-processing-module-import", "-o", "/build/TemporaryDirectory.GSzyO9/swift-argument-parser-manifest"])
/build/TemporaryDirectory.GSzyO9/swift-argument-parser-manifest: error while loading shared libraries: libdispatch.so: cannot open shared object file: No such file or directory
```

I wonder if this is specific to swift-argument-parser 1.3.0. It's used by other components in the toolchain, but they're still on older versions.
