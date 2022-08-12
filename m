From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules: don't set trimpath for tests
Date: Fri, 12 Aug 2022 21:00:19 +0000
Message-ID: <182665.c1213516514@nixpkgs.nixlore.dev>
In-Reply-To: <182665@nixpkgs.nixlore.dev>
References: <182665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182665#issuecomment-1213516514
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the build failure in localtime to this commit:
```
localtime-unstable> checking for references to /build/ in /nix/store/ls326km7n977nj8hg1szaciiz01fa2gw-localtime-unstable-2022-02-20...
error: output '/nix/store/ls326km7n977nj8hg1szaciiz01fa2gw-localtime-unstable-2022-02-20' is not allowed to refer to the following paths:
         /nix/store/i0rdvlkvc5sz0dr87s379j0i4xmnwrp5-go-1.18.4
```

It looks like the problem is that localtime runs `go build` in the `installPhase`, and relies on `-trimpath` being set then. I submitted [a fix for localtime](https://github.com/NixOS/nixpkgs/pull/186336), but would it make sense to restore `-trimpath` after the `checkPhase`? Or maybe just run the tests with the export in a subshell?

@lovesegfault
