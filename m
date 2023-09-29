From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make Quarto available on all platforms
Date: Fri, 29 Sep 2023 15:19:10 +0000
Message-ID: <258043.c1741058486@nixpkgs.nixlore.dev>
In-Reply-To: <258043@nixpkgs.nixlore.dev>
References: <258043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258043#issuecomment-1741058486
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> From https://github.com/NixOS/nixpkgs/issues/251957#issuecomment-1725063775, I saw that [here](https://github.com/b-rodrigues/nixpkgs/blob/1a5bf733d96e5ea458aee52dc487b7350115d5aa/pkgs/development/libraries/quarto/default.nix#L20-L35) that src and sourceRoot is set depending on the host system (it downloads the linux source for linux, and the darwin source for darwin). I think this is missing from your PR?

Actually this is not needed. In my first experiments, I download the linux tarball for linux, and the darwin tarball for darwin, hence why `src` and `sourceRoot` had to be set specifically for each platform. However, it turns out that this is not needed and that the linux tarball works on any platform, which explains why the code in this PR doesn’t include this.

> If this is the case, I think we can keep the platforms field, but add the `x86_64-darwin` system inside it.

In that case we would also need to add `aarch64-darwin` and `aarch64-linux`, right?

>If possible, I'd like the formatting changes to be in a separate commit, but only for the indentation part ([ ] instead of [] is actually more common in nixpkgs).
 We have an amazing [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md) file, which tells you the commit message conventions (section [Commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions)).

Thanks! Sorry I’ll read it and amend my commits!

> Be careful mentioning people in PR and committing, I received an email for each commit afterwards.

Sorry! What would be the best way to notify package mantainers?
