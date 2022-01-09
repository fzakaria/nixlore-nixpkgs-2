From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Safe and readable ExecStart for systemd proposal
Date: Sun, 09 Jan 2022 12:56:08 +0000
Message-ID: <154123.c1008292677@nixpkgs.nixlore.dev>
In-Reply-To: <154123@nixpkgs.nixlore.dev>
References: <154123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/154123#issuecomment-1008292677
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It didn't occur to me that `script` doesn't replace `args`.

> scripts could be supported by providing another attr `script` that is mutually exclusive with `exe`

This should use ~`mkAliasDefinitions`~`mkDerivedConfig`, so that the priority behavior, including the mutual exclusion, works.

> attributes {start,preStart,postStart,reload,stop,postStop}Commands.

I wish systemd had a more specific term for these lines, but "command" seems to it. "Exec" could be an alternative, but I feel that would just look weird, comparatively.

> `[ int float string expansion ]`

`[ string expansion int float ]` order of relevance and frequency.

So, only nitpicking.

These are some good decisions you've made.
