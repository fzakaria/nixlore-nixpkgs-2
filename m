From: "adamse" <adamse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Consider building GHC with Haskell libraries linked in statically
Date: Wed, 21 Jul 2021 13:33:40 +0000
Message-ID: <129245.c884193785@nixpkgs.nixlore.dev>
In-Reply-To: <129245@nixpkgs.nixlore.dev>
References: <129245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129245#issuecomment-884193785
X-GitHub-Login: adamse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the main issue is linking the RTS statically, this currently causes GHCi and TemplateHaskell to use the home grown runtime linker to load other haskell packages object code. I don't quite remember all the details here though.

I think that on some targets it would be possible to use dlopen instead of the ghc rts linker even with a statically linked rts (with ld's `--dynamic-list` for rts symbols), but this requires work on GHC and I understand that not all targets have a functioning dl library (musl?).
