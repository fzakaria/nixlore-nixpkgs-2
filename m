From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Mon, 09 Jan 2023 17:32:32 +0000
Message-ID: <144747.c1375998089@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1375998089
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tl;DR: I think to get away without patching `nixpkgs` you just need to use unppatched `fetchurl`.

Of course, but this used to work. Adding autoreconfHook to openssl *and* adding zlib to perl break the config.replaceStdenv feature, see Commit https://github.com/NixOS/nixpkgs/pull/144747/commits/3a7898036b21c896bdedc0815dda50ebecc3889a where autoreconfHook is fixed.

I've *just* wanted to restore this feature I used since many years. Then we could discuss how to enhance the overriding of glibc from early stages (see https://github.com/NixOS/nixpkgs/issues/50329 and https://github.com/NixOS/nixpkgs/issues/129595)

> You also have glibc<->nss_sss recursion which feels similar to libidn2<->glibc one with a caveat that you do have an nss_sss reference to glibc: "--with-nscd=${prev.glibc.bin}/sbin/nscd".

Good point, thanks.
