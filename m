From: "andychu" <andychu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: separate assignment and export
Date: Sat, 11 Dec 2021 17:00:59 +0000
Message-ID: <150272.c991712381@nixpkgs.nixlore.dev>
In-Reply-To: <150272@nixpkgs.nixlore.dev>
References: <150272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150272#issuecomment-991712381
X-GitHub-Login: andychu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(OSH author here)

Yeah I agree with the quoting issue, a possible solution is something like:

```
printf -v $2 %q "$1"
```

This is used in bash-completion:

https://github.com/scop/bash-completion/blob/master/bash_completion#L557

That function also has a lot of other "hairs" but I think it's due to needing to satisfy GNU readline input.  I think the `%q` should be sufficient for bash `eval`, since you might get a `$'\n'` string, but not 100% sure.

OSH currently supports

    export foo${suffix}=bar

but not

    export foo${suffix}+=bar

It's possible we should add the latter.  Though I agree that separating the steps is clearer code (if it can be done equivalently)
