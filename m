From: "betaboon" <betaboon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsmasq: fix cross-compilation
Date: Sat, 11 Jul 2020 12:37:11 +0000
Message-ID: <91422.c657056969@nixpkgs.nixlore.dev>
In-Reply-To: <91422@nixpkgs.nixlore.dev>
References: <91422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91422#issuecomment-657056969
X-GitHub-Login: betaboon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

somehow the verification-mail ended up in a spam-directory ...
the patch is now here:
http://lists.thekelleys.org.uk/pipermail/dnsmasq-discuss/2020q3/014177.html

in the meantime i contacted Simon kelly directly and he came back to me with these thoughts:

> As for the patch, my understanding is that this allows those variables
> to be set by setting environment variables before invoking make. The
> current arrangement is to set those either by editing the makefile, or
> from the make command line, like.
> 
> make COPTS=-DHAVE_DNSSEC DESTDIR=/
> 
> I'm somewhat concerned about just letting the environment override this
> stuff: it's not as if there's even a controlled namespace that all the
> variables sit in: It's quite conceivable that, say BUILDDIR could be set
> by something completely different and then mysteriously break a build.
> 
> I checked a few source trees that happen to be in my home directory, and
> neither BIND or libnettle do this.
> 
> Is there another way to fix the problem?
