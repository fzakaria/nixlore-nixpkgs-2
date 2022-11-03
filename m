From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: New GCC packaging -- separating compilers from runtime libraries
Date: Thu, 03 Nov 2022 23:40:14 +0000
Message-ID: <132340.c1302794368@nixpkgs.nixlore.dev>
In-Reply-To: <132340@nixpkgs.nixlore.dev>
References: <132340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132340#issuecomment-1302794368
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been exploring this. After the `buildPhase` of `gcc.cc` as it currently exists, all the of the libraries are split apart:

```
$ pwd
/tmp/build/x86_64-unknown-linux-gnu
$ ls
libatomic  libgcc  libgomp  libitm  libquadmath  libsanitizer  libssp  libstdc++-v3  libvtv
```

If we are willing to accept having them all built together, then splitting them into separate components at install time wouldn't be hard. We could have each library as a separate output of `gcc.cc`. At the very least, this would be a step towards fixing a lot of the issues related to using `clang` with the GNU C++ standard library.

Everything I said above seems kind of obvious, so there must be some reason why it isn't a great idea.
