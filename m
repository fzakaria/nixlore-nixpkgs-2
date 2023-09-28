From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Thu, 28 Sep 2023 04:02:56 +0000
Message-ID: <247401.c1738400376@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1738400376
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not entirely sure how TSClibc provides access to libc functions like `fclose`/`fopen`, but my theory is that 71d9e0fe766a3c22a730995b9d024960970670af (`libio: Add __nonnull for FILE * arguments of fclose and freopen`) from glibc is the culprit.

That’s probably it. When Swift imports `fclose` with the new glibc, the nullability annotation is causing it to be mapped over to `UnsafeMutablePointer<FILE>` instead of `UnsafeMutablePointer<FILE>?`.

> When starting a `swift repl` from `master`, I also get `UnsafeMutablePointer<FILE>?` back from `fopen` (when importing `Glibc`) and `fclose` works because it accepts this type. However, according to the error this is no longer the case anymore. So it seems as if the `__nonnull` is related (this would be an explanation why this regression could be observed after the glibc bump only). However as I said, I don't know enough about Swift internals to know how access to libc is implemented in there.

Swift can import C headers. Types will be mapped over to Swift types, and functions will have a C calling convention.

https://developer.apple.com/documentation/swift/imported-c-and-objective-c-apis

> Also, I didn't even know that Swift is that much of a thing on Linux. Anyways cc @stephank @toonn @figsoda @reckenrode who most recently worked on swift.

It technically is, but the situation isn’t great. There are portability issues between Linux and Darwin due to different Foundation implementations. (There’s a rewrite that should help, but it’s not ready yet.)
