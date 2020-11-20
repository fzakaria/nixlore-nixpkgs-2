From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell builds do not always build/source test dependencies
Date: Fri, 20 Nov 2020 07:58:08 +0000
Message-ID: <104349.c730996225@nixpkgs.nixlore.dev>
In-Reply-To: <104349@nixpkgs.nixlore.dev>
References: <104349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-730996225
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@expipiplus1 I'm sorry, I think we might be talking past each other.

In my previous post (https://github.com/NixOS/nixpkgs/issues/104349#issuecomment-730958996), I was trying to explain our two choices between providing arguments to `shellFor` to disable/enable tests and benchmarks, or just always having `shellFor` enable tests and benchmarks on the virtual Haskell package it creates.

> I do see the rationale for disabling this though, but I think there's no harm in enabling these both by default as they do nothing when nothing in the package set requests test or bench depends.

I think you're talking here about the following:  Assuming we do provide arguments to `shellFor` to disable/enable tests and benchmarks (currently we only have the argument for benchmarks), do we let the default value be `true` or `false`?

I agree with you that defaulting them both to `true` make sense, for the reasons you give.

I defaulted `doBenchmarks` to `false` so that the hash wouldn't change for anyone currently using `shellFor`.  However, I don't feel strongly about this.  We could change it to true.  Ideally we would also add a Release Note about this.
