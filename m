From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Path library design
Date: Fri, 18 Nov 2022 19:48:50 +0000
Message-ID: <200718.c1320458649@nixpkgs.nixlore.dev>
In-Reply-To: <200718@nixpkgs.nixlore.dev>
References: <200718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200718#issuecomment-1320458649
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I almost forgot about this, [since recently](https://github.com/NixOS/nix/pull/5066), Nix supports paths with interpolation:

```
nix-repl> /foo/${"bar"}                  
/foo/bar
```

Only works when starting with a `/` though, so if you want to append to an absolute path in a variable:

```
nix-repl> foo = /base

nix-repl> /${foo}/bar 
/base/bar
```

Not sure about this, it's not very pretty, but a [`/` path operator](https://github.com/NixOS/nix/issues/7301) also has problems (I left a comment). An explicit function for this like `join` might be better after all, and it wouldn't have the problem you described with the proposal from my previous comment):
```
join [ /foo "bar" ] -> /foo/bar
# We could also do
join /foo "bar"
```
