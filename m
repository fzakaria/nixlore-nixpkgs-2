From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.go: build fails
Date: Sat, 17 Dec 2022 00:39:25 +0000
Message-ID: <196111.c1355879744@nixpkgs.nixlore.dev>
In-Reply-To: <196111@nixpkgs.nixlore.dev>
References: <196111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196111#issuecomment-1355879744
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@superherointj this is the tracking issue for pkgsMusl.go, let's discuss that here.

We need a (bootstrap) go compiler to build our go compiler. For glibc, we download the official binary distribution.
But the official binary distribution does not provide a musl version.

- The most simple and obvious option is to build an own musl bootstrap go compiler (via nixpkgs pkgsCross.musl64.go), host it somewhere and in the pkgsMusl package set download and use that.

- gccgo is a potential solution, but I tried and it is a lot of work to get it running, since it does not build with musl libc without patches. Alpine does this, and they are working towards upstreaming the patches, so it might become a viable solution in the future.

- And a third option, is using [gcompat](https://git.adelielinux.org/adelie/gcompat) to run the glibc bootstrap compiler with musl using a shim. This is what void-linux does.
