From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Embedded target triplets (system, config) are used and interpreted incorrectly
Date: Sun, 10 Jul 2022 10:06:28 +0000
Message-ID: <165836.c1179697221@nixpkgs.nixlore.dev>
In-Reply-To: <165836@nixpkgs.nixlore.dev>
References: <165836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165836#issuecomment-1179697221
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Holy cow this is so crazy.

> If there is a 4 part which GNU config doesn't understand, we can submit a patch.

Yeah, `aarch64-solo5-none-elf`.

The problem is [this case-block](http://git.savannah.gnu.org/gitweb/?p=autoconf.git;a=blob;f=build-aux/config.sub;h=63c1f1c8b5e2d881e106d8951a11c6c94ae6352b;hb=HEAD#l1742) in `config.sub`.  It is the only thing in all of `config.sub` that will do multi-field validation (i.e. possibly exit nonzero) when you submit a four-field string.  All the other checks are confined to checking one of the four fields in isolation, or else are only used on three-or-less-component strings (i.e. disambiguation).

This kind of torpedoes my plans.  I have deleted two long-winded comments I wrote earlier in this PR, since they are no longer worth reading.  I had assumed that everything in `config.sub` was either disambiguation or single-field validation.
