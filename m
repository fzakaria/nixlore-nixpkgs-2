From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: prefix number with underscore
Date: Sun, 16 Aug 2020 03:22:58 +0000
Message-ID: <95553.r468030523@nixpkgs.nixlore.dev>
In-Reply-To: <95553@nixpkgs.nixlore.dev>
References: <95553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95553#pullrequestreview-468030523
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is necessary. Though, other Nixpkgs maintainers can agree or disagree, and my judgement shouldn't be a blocker.

The reason it is required for packages is that on the command-line, `--attr` can't work with leading numbers:

```
~/tmp/nixpkgs/nixpkgs 1 $ nix-build -A 0x0
error: syntax error, unexpected INT, at /Users/samuel/tmp/nixpkgs/nixpkgs/pkgs/top-level/all-packages.nix:531:3
```

(You can modify `all-packages.nix` to provide a 0x0 if you want, but the result is the same if it isn't there.)

I don't think we're expected to interact with maintainers using `--attr`; at the time we will, this could be re-considered. After all, this is a relatively minor mechanical change, so hopefully this is a triviality.

In addition, `handle` is not forcibly the same as a GitHub alias. It is possible a user uses Nixpkgs without a GitHub account, even contributes without a GitHub account (yes, technically things are in place for that), and has a prefixed underscore for their handle. In that instance it becomes a bit annoying :) Though we're erring in the world of [aggravating edge cases](https://twitter.com/badedgecases), so don't mind that last point too much.
