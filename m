From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make epmd optionnal with Pleroma service
Date: Thu, 02 Sep 2021 01:11:31 +0000
Message-ID: <136405.c910986221@nixpkgs.nixlore.dev>
In-Reply-To: <136405@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405#issuecomment-910986221
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the PR!

I think it needs a little bit more to de-activate epmd.
pleroma has a vm.args.eex file https://git.pleroma.social/pleroma/pleroma/-/blob/develop/rel/vm.args.eex
You will need to `echo "-start_epmd false" >>` into it (coming from https://erlang.org/doc/man/erl.html#start_epmd)
otherwise, when the release starts epmd will be started automatically.
(you can make that last modification unconditional, so that epmd is started as a separate process when it is started).

@NinjaTrappeur @petabyteboy @yu-re-ka  might be interested by this.

@NixOS/beam might be interested too
