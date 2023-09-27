From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Wed, 27 Sep 2023 20:37:19 +0000
Message-ID: <247401.c1738044407@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1738044407
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is that `swift-tools-support-core` fails like this:
```
swift-tools-support-core> /build/swift-tools-support-core-ac4871e/Sources/TSCBasic/FileSystem.swift:428:24: error: value of optional type 'UnsafeMutablePointer<FILE>?' (aka 'Optional<UnsafeMutablePointer<_IO_FILE>>') must be unwrapped to a value of type 'UnsafeMutablePointer<FILE>' (aka 'UnsafeMutablePointer<_IO_FILE>')
swift-tools-support-core>         defer { fclose(fp) }
swift-tools-support-core>                        ^
```
I'm not entirely sure how TSClibc provides access to libc functions like `fclose`/`fopen`, but my theory is that 71d9e0fe766a3c22a730995b9d024960970670af (`libio: Add __nonnull for FILE * arguments of fclose and freopen`) from glibc is the culprit.

When starting a `swift repl` from `master`, I also get `UnsafeMutablePointer<FILE>?` back from `fopen` (when importing `Glibc`) and `fclose` works because it accepts this type. However, according to the error this is no longer the case anymore. So it seems as if the `__nonnull` is related (this would be an explanation why this regression could be observed after the glibc bump only). However as I said, I don't know enough about Swift internals to know how access to libc is implemented in there.

Also, I didn't even know that Swift is that much of a thing on Linux.
Anyways cc @stephank @toonn @figsoda @reckenrode who most recently worked on swift.
