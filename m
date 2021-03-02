From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda fails to build Hello world
Date: Tue, 02 Mar 2021 11:22:06 +0000
Message-ID: <114787.c788835476@nixpkgs.nixlore.dev>
In-Reply-To: <114787@nixpkgs.nixlore.dev>
References: <114787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114787#issuecomment-788835476
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you try
> 
> ```
> agda -l standard-library-1.5 leftpad.agda
> ```
> 
> and see if this resolves the issue. Nix lets agda know where it can find the standard library, but does not tell it to use it.

I get: 


```
$ agda -l standard-library-1.5 leftpad.agda
/home/turion/elixir/nx_showcase/leftpad.agda:1,8-15
The name of the top level module does not match the file name. The
module leftpad should be defined in one of the following files:
  /nix/store/yym449y2zinsp5jrqpg6nykkdyz2aidi-standard-library-1.5/src/leftpad.agda
  /nix/store/yym449y2zinsp5jrqpg6nykkdyz2aidi-standard-library-1.5/src/leftpad.lagda
  /nix/store/xdw06lf04s5qigckz6gyvmcs5sm2fls8-Agda-2.6.1.2-data/share/ghc-8.10.3/x86_64-linux-ghc-8.10.3/Agda-2.6.1.2/lib/prim/leftpad.agda
  /nix/store/xdw06lf04s5qigckz6gyvmcs5sm2fls8-Agda-2.6.1.2-data/share/ghc-8.10.3/x86_64-linux-ghc-8.10.3/Agda-2.6.1.2/lib/prim/leftpad.lagda
```

This works though:

```
$ agda -l standard-library-1.5 -i . leftpad.agda
Checking leftpad (/home/turion/elixir/nx_showcase/leftpad.agda).
Unsolved metas at the following locations:
  /home/turion/elixir/nx_showcase/leftpad.agda:5,8-11
```

This is also how it is called [in the integration test](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests/agda.nix), and thus the behaviour that is guaranteed to work.

> > **Additional context**
> > There's no documentation on how to make a usable Agda environment in NixOS.
> 
> Does this not contain the information you need? https://nixos.org/manual/nixpkgs/stable/#agda

It seems that you're using nix flakes? I haven't tried them yet, but if this is the case, and you get it to work, can you comment here briefly and we can work that into a PR.
