From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeus-zmq: init at 1.1.0
Date: Mon, 24 Jul 2023 16:47:14 +0000
Message-ID: <244775.c1648259597@nixpkgs.nixlore.dev>
In-Reply-To: <244775@nixpkgs.nixlore.dev>
References: <244775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244775#issuecomment-1648259597
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I definitely don't see why "syntactic sugar"-ness should be a great proxy for "amenable to automation"-ness.

Syntatic sugar is (usually) easier to automate because its evaluation is simpler, not requiring the full power of an evaluator. Sometimes it can be executed via macro substitution (similar to `#define` in C/C++).

On the other hand, the `with` construction effectively requires the full power of an evaluator, because it loads potentially arbitrary code.

> so that an experimental new language (Nickel) is easier to write,

Nickel is just an example of real world case use. It is not the kernel of the argument.
The text itself cites a thing that is far from being a niche nowadays: Language Server Protocol clients.

What I was pointing out is that `with` is a nasty keyword, and especially nested `with`s should be avoided.
(And, incidentally, instances of such nastiness were found in production code.)

I can live with `with lib.maintainers; [ chesterton scotus schopenhauer ];`, but stacking `with lib; { . . . with maintainers; [ . . . ] };` is way more controversial.

> if the elimination of with doesn't eventually happen tree-wide in Nixpkgs anyway?

_If_.

> Anyway, I've made the changes, thanks for working through this with me :)

That's fine. This will be useful as a reference in the future.
