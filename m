From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-wrapper: add __NIX_ARGV0 promise for interpreted shebang scripts
Date: Fri, 11 Jun 2021 21:34:47 +0000
Message-ID: <126248.c859921948@nixpkgs.nixlore.dev>
In-Reply-To: <126248@nixpkgs.nixlore.dev>
References: <126248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126248#issuecomment-859921948
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bash scripts, themselves (being shebang script) suffer from the problem.

Yes, otherwise we wouldn't have this issue. `__NIX_ARGV0` works around the problem by using the environment to pass information instead of `argv[0]` (which is destroyed by shebang scripts).

In my proposed solution, both wrappers would contain the lines
```sh
export __NIX_ARGV0="${__NIX_ARGV0-$0}"
exec -a "${__NIX_ARGV0-$0}" ...
```
so the first `thunar` wrapper sets `__NIX_ARGV0` to `thunar` and calls `.thunar-wrapped_`, which then calls `exec -a thunar .thunar-wrapped`, which is what we want.
 
> The correct way, here too, would be a C-wrapper that interpretes shebang scripts appropriately (as we would expect them to be interpreted for the purpose of our wild usage of wrappers).
> 
> However your use case might be a weight on the scale in favor of implementing such C wrapper.

Sure, but while we wait for that to happen, it might make sense to merge this 2-line fix.
