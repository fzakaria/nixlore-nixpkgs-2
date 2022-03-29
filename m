From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.10.0 -> 0.11.1
Date: Tue, 29 Mar 2022 02:32:13 +0000
Message-ID: <162058.c1081336666@nixpkgs.nixlore.dev>
In-Reply-To: <162058@nixpkgs.nixlore.dev>
References: <162058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162058#issuecomment-1081336666
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into the same issue linked in the repo:
```
make: Nothing to be done for 'bins'.
mkdir -p /nix/store/mw0y1n14igy3aahjp5dbz1cjw8y4hzsa-lowdown-0.11.1/bin
mkdir -p /nix/store/6ycr4vd5zc7ha3ayrvd8jvsvvclyv45x-lowdown-0.11.1-man/share/man/man1
mkdir -p /nix/store/6ycr4vd5zc7ha3ayrvd8jvsvvclyv45x-lowdown-0.11.1-man/share/man/man5
mkdir -p /nix/store/lc9nnskfbr9na8x42kxwy8jc4q0icx47-lowdown-0.11.1-dev/share/lowdown/odt
install -m 0444 share/odt/styles.xml /nix/store/lc9nnskfbr9na8x42kxwy8jc4q0icx47-lowdown-0.11.1-dev/share/lowdown/odt
install -m 0555 lowdown /nix/store/mw0y1n14igy3aahjp5dbz1cjw8y4hzsa-lowdown-0.11.1/bin
install -m 0555 lowdown-diff /nix/store/mw0y1n14igy3aahjp5dbz1cjw8y4hzsa-lowdown-0.11.1/bin
for f in man/lowdown.1.html man/lowdown-diff.1.html man/lowdown.5.html ; do \
	name=`basename $f .html` ; \
	section=${name##*.} ; \
	install -m 0444 man/$name /nix/store/6ycr4vd5zc7ha3ayrvd8jvsvvclyv45x-lowdown-0.11.1-man/share/man/man$section ; \
done
clang -shared -o liblowdown.so.1 autolink.o buffer.o diff.o document.o entity.o gemini.o html.o html_escape.o latex.o library.o libdiff.o nroff.o odt.o smartypants.o term.o tree.o util.o compats.o   -Wl,-soname,liblowdown.so.1
ld: unknown option: -soname
clang-11: [0;1;31merror: [0mlinker command failed with exit code 1 (use -v to see invocation)[0m
make: *** [Makefile:186: liblowdown.so] Error 1
```
