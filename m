From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMerge: automatic buildEnv's with chained packages
Date: Tue, 31 Aug 2021 07:36:54 +0000
Message-ID: <136263.c908979258@nixpkgs.nixlore.dev>
In-Reply-To: <136263@nixpkgs.nixlore.dev>
References: <136263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136263#issuecomment-908979258
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please don't do this. It creates problems rather than solve any.

I condemn "fluent apis" because
 - they create wrong expectations
 - they abuse syntax, inhibiting learning. `.` is generally supposed to access a "part" or "method", not to combine arbitrary stuff
 - they inevitably have limitations that cause a casual contributor to some project to get stuck
    > does not work with non-top level derivations
 - they don't follow the rules for proper composition

An alternative solution: use bash syntax: `nixpkgs#{hello,figlet,cowsay}`

```
$ echo nixpkgs#{hello,figlet,cowsay}
nixpkgs#hello nixpkgs#figlet nixpkgs#cowsay
```

This could be added to the shebang parser as well.
