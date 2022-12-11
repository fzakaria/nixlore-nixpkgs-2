From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Sun, 11 Dec 2022 12:10:10 +0000
Message-ID: <175125.c1345537787@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1345537787
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I know what's happening. The [channel derivation](https://github.com/NixOS/nixpkgs/blob/fd57780d9c3c311d600a531fb91dbfac17be8d0e/nixos/modules/installer/cd-dvd/channel.nix#L15-L29) only turns out to have references (and hence `readFile <nixpkgs/foo>` to have a non-empty context) if some of the build inputs to the channel derivation are referenced in the nixpkgs tree. In your case there are files named `one` and `two` containing derivations that reference `/nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh`, and since the default builder is also used by `runCommand`, it gets included in the context.

I have confirmed that Nix 2.12 (https://github.com/NixOS/nix/pull/7260) fixes the underlying problem on the Nix side. On the nixpkgs side, the problem is that random untracked files can end up on the ISO or in the tests, which harms reproducibility as I mentioned in https://github.com/NixOS/nixpkgs/pull/204178#issue-1473475374 (I'm guessing that people who observed tests failing also had derivations lying around in their nixpkgs).

Flakes would solve this issue, but it would be nice if we could also just tell `cleanSource` not to include untracked files somehow.

Thanks for your help in troubleshooting this!
