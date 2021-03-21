From: "civodul" <civodul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build Guile bindings for GnuTLS package
Date: Sun, 21 Mar 2021 16:54:04 +0000
Message-ID: <117042.c803621300@nixpkgs.nixlore.dev>
In-Reply-To: <117042@nixpkgs.nixlore.dev>
References: <117042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/117042#issuecomment-803621300
X-GitHub-Login: civodul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

> ice-9/boot-9.scm:752:25: In procedure dispatch-exception:
> In procedure dynamic-link: file: "/private/tmp/nix-build-gnutls-3.6.15.drv-6/gnutls-3.6.15/guile/src/guile-gnutls-v-2", message: "file not found"
> make[3]: *** [Makefile:2521: modules/gnutls.go] Error 1

That looks fishy.  Is `guile-gnutls-v2.so` around?

GnuTLS is known to work with Guile 1.8, 2.x, and 3.0; 3.0 is the current stable series, I'd recommend targeting it.
