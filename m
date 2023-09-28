From: "aehlig" <aehlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] justbuild: init at 1.2.1
Date: Thu, 28 Sep 2023 06:46:15 +0000
Message-ID: <256884.c1738561675@nixpkgs.nixlore.dev>
In-Reply-To: <256884@nixpkgs.nixlore.dev>
References: <256884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256884#issuecomment-1738561675
X-GitHub-Login: aehlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> May be easier to mark broken on `stdenv.isDarwin` with reference to this comment if you don't have hardware to debug and fix this. (unless someone wants to dig in deeper)

That is definitely the best solution for now, as none of the upstream developers uses darwin, so it will be hard to maintain.

Just out of curiosity, ...

> ```
> /private/tmp/nix-build-justbuild-1.2.1.drv-0/build/src/src/buildtool/file_system/file_system_manager.hpp:1159:31: error: ‘read’ was not declared in this scope; did you mean ‘fread’?
>  1159 |             while ((len = read(in.fd, buf.data(), buf.size())) > 0) {
>       |                           ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> ```

... does darwin implement enough of `read(2)` and friends? In this case it would be, ironically, upstream's attempt to keep at least the base libraries portable what caused the non-portability: `read(2)` is declared in `unistd.h` and that include is "helpfully" guarded by `#ifdef __unix__`.
https://github.com/just-buildsystem/justbuild/blob/959cd90083d0c783389cd09e187c98322c16469f/src/buildtool/file_system/file_system_manager.hpp#L30-L35

Hence I wonder if simply adding `"-D__unix__"` to the lists of `ADD_CXXFLAGS` works around that issue. However, that's upstream trying to learn from their mistakes; as mentioned, for this package I agree that marking as linux-only is the best way to move forward.
