From: "steshaw" <steshaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rescuetime: 2.16.2.1 -> 2.16.3.1
Date: Sat, 22 Aug 2020 23:28:05 +0000
Message-ID: <95883.c678708435@nixpkgs.nixlore.dev>
In-Reply-To: <95883@nixpkgs.nixlore.dev>
References: <95883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95883#issuecomment-678708435
X-GitHub-Login: steshaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Many thanks for your help, @danieldk 👍.

Any idea what happened with the rebase? What wrongness did you experience?

BTW, when I run 
```sh-session
$ nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr --post-result 95883
```

The only comment posted is as [above](https://github.com/NixOS/nixpkgs/pull/95883#issuecomment-678704416). That's a bit barer than the comment you posted. I presume you used `--post-result` as well? You may have a later version of `nixpkgs-review` than me. Was the "package built... binary works" comment automatically generated?

When I previously ran the following according to the PR template, I didn't realise that I shouldn't have used `wip` as I'd already committed the change (as you would when you are raising a PR).

```sh-session
nix-shell -p nixpkgs-review --run "nixpkgs-review wip"
```

Perhaps the PR template may benefit from updating to recommend one of the following:

```sh-session
$ nix run nixpkgs.nixpkgs-review -c nixpkgs-review pr --post-result 95883
```

or

```sh-session
$ nix run nixpkgs.nixpkgs-review -c nixpkgs-review rev HEAD
```

Neither was I aware that I was dropped into a shell. Even after reading the `nixpkgs-review` documentation, I'm not sure what kind of testing I can do in that shell. There's no `result` soft-link and the `rescuetime` in PATH is just my system one `/run/current-system/sw/bin/rescuetime`.
