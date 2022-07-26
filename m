From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freshBootstrapTools: rename from stdenvBootstrapTools
Date: Tue, 26 Jul 2022 06:38:32 +0000
Message-ID: <182058.c1195068079@nixpkgs.nixlore.dev>
In-Reply-To: <182058@nixpkgs.nixlore.dev>
References: <182058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182058#issuecomment-1195068079
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Personally I don't care what the package is called.
> 
> But I think the bug here isn't the package name, it's the fact that name collisions cause jobs to be dropped silently. Simply renaming the package is a band-aid; this will happen again somewhere else. The way [it got this name](https://github.com/NixOS/nixpkgs/pull/168650#issuecomment-1107361774) in the first place is out of a desire to have the same name for jobs in both `release` and `release-cross`.

Is your suggestion to not rename the package and make it work? Or have an eval to fail loudly? (that would still require a rename).

Failing loudly should be easier by slightly changing the way attrs are merged. Say, some equivalent of

```
nix-repl> let as = { a = 1; }; in as // { a = 2; }
{ a = 2; }

nix-repl> let as = { a = 1; }; bs = { a = 2; }; in { inherit (as) a; inherit (bs) a; }
error: attribute 'a' already defined at (string):1:56

       at «string»:1:72:

            1| let as = { a = 1; }; bs = { a = 2; }; in { inherit (as) a; inherit (bs) a; }
             |      
```
