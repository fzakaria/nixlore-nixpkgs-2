From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Sat, 12 Jun 2021 12:18:05 +0000
Message-ID: <126248.c860045872@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-860045872
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the zeroth argument gets skipped

`$0 != NAME` is the noticeable fact that I wanted to point out, above.

Regardless, `$1 == 8` is the interesting bit that satisfies `man execve` cited in the PR message ("no way"). It is the same behaviour as if you where to see actual shebang substitution: try to do the same with a python script. The result is the same, but in distinction to bash, `NAME` is never passed as an argument.

The only reasoning that I have for this observation is that bash gets evaluated by the stdenv (of whatever, execve?) and does not need any interpreter invokation, while it seems to actively mimic the behaviour observed during interpreter invocation.

In conclusion, bash behaves no different, so the right solution (without "layer violation") shoudn't be any different. q.e.d.
