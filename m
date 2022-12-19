From: "nmeum" <nmeum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.go: build fails
Date: Mon, 19 Dec 2022 17:05:27 +0000
Message-ID: <196111.c1357968334@nixpkgs.nixlore.dev>
In-Reply-To: <196111@nixpkgs.nixlore.dev>
References: <196111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196111#issuecomment-1357968334
X-GitHub-Login: nmeum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > * gccgo is a potential solution, but I tried and it is a lot of work to get it running, since it does not build with musl libc without patches. Alpine does this, and they are working towards upstreaming the patches, so it might become a viable solution in the future.

Hello, I maintain the Alpine Go package 👋 With the exception of [a single libucontext-related patch](https://gcc.gnu.org/pipermail/gcc-patches/2022-December/608793.html) all of our patches have been upstreamed. You only need to backport these patches from [gofrontend Git HEAD]( https://github.com/golang/gofrontend) to whatever GCC version you are using. I believe this to straightforward at this point (many patches are also already part of the GCC 12 release branch). Using gccgo over a pre-built Go binary also has the advantage that the [bootstrap process becomes more transparent](https://bootstrappable.org/benefits.html).
