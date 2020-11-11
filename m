From: "cresh" <cresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc fails to build on macOS
Date: Wed, 11 Nov 2020 10:27:27 +0000
Message-ID: <103356.c725340836@nixpkgs.nixlore.dev>
In-Reply-To: <103356@nixpkgs.nixlore.dev>
References: <103356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103356#issuecomment-725340836
X-GitHub-Login: cresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> First of all, I think that you meant @edolstra and not `@eelco`, please check in `maintainers/maintainer-list.nix` first which GitHub handle is _actually_ associated with a maintainer.

Sorry, I didn't know about that indirection, I'll keep it in mind for the future.

> Also, do you have something like `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1` set in your environment? Because `glibc` is actually supported for Linux platforms _only_ and shouldn't even evaluate on darwin.

Yes, I do have that environment variable set; and I actually do not want to install `glibc` on my system directly, it is a failed transitive dependency for `clj-kondo`, which I actually meant to install. For this bug report I just narrowed it down to the `glibc` problem:

```
builder for '/nix/store/wnq9m218wjbk418m2b8gsng1s8kamacn-glibc-2.32.drv' failed with exit code 1
cannot build derivation '/nix/store/zgbfm456d29mam2xg1kbdh5sip20rb00-graalvm11-ce-20.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4l8kxsrv7pzwgdfv3nnz7jgfqli31cql-clj-kondo-2020.11.07.drv': 1 dependencies couldn't be built
error: build of '/nix/store/4l8kxsrv7pzwgdfv3nnz7jgfqli31cql-clj-kondo-2020.11.07.drv' failed
```

Thanks for looking into it!
