From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: INI format doesn't support nested sections
Date: Sat, 29 Oct 2022 18:40:34 +0000
Message-ID: <197598.c1295932270@nixpkgs.nixlore.dev>
In-Reply-To: <197598@nixpkgs.nixlore.dev>
References: <197598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197598#issuecomment-1295932270
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's also a strong case to be made that if someone asks for `settings.foo.bar.val = 42;` they do in fact mean `[foo.bar] val = 42` -- it's IMO hard to think of another way this could work.

My thoughts exactly. It is a Nix convention that `foo.bar = 42;` is no different from `foo = { bar = 42; };`, and that translates into pretty much every configuration format, except INI. Enforcing consistency when we can afford it is a pretty good decision IMO, especially when the only other outlier with incosistent semantics is a submodule type (which is already an issue, at least in the Github sense: #161566).

> This could be as simple as moving this behavior to toINI itself and updating tests.

That's great news. I've seen that we have `toGitINI`, but I kinda missed the fact that we can re-use it.
Perhaps `toGitINI` might just become a `toINI` with slightly different semantics (maybe turned on with a flag?).
