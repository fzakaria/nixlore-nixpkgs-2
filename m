From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailpit: init at 1.7.1
Date: Wed, 12 Jul 2023 06:04:37 +0000
Message-ID: <242829.c1631901200@nixpkgs.nixlore.dev>
In-Reply-To: <242829@nixpkgs.nixlore.dev>
References: <242829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242829#issuecomment-1631901200
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this a duplicate of #242719 ?

Oh! I must've searched the issue tracker before it was open. :)

> Wow. Now I know how to get libtool working on darwin 😅

It seems to expect the Darwin native libtool, which has different parameters. Normally, including `cctools` as a build input breaks stuff, because wrapped versions are already part of stdenv, and including it again puts unwrapped versions in PATH. So I'm also a little confused why it works fine in this case, but maybe that has to do with the recent switch to `cctools-llvm`.

> I just noticed a bit too late, that the CI is not able to build the derivation.

Hmm, I don't understand the ofborg failures. I just did build on the `x86_64-linux` community builder, and it's fine here.
