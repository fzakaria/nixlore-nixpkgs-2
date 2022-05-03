From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Frequent `Killed: 9` with rust on M1 Mac
Date: Tue, 03 May 2022 21:06:49 +0000
Message-ID: <162795.c1116657661@nixpkgs.nixlore.dev>
In-Reply-To: <162795@nixpkgs.nixlore.dev>
References: <162795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162795#issuecomment-1116657661
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if this may have been related to using <https://github.com/michaeleisel/zld/issues/110> the whole time; today I started getting the same crashes *outside* of nix, using rustc 1.60.0.

I've updated my example repo to a flake: <https://github.com/n8henrie/killed-9-example>

Interestingly, I can run `nix develop -i` in that repo and reproduce the crash -- but when I remove the `zld` relevant config from `~/.cargo/config`, the crash also resolves in the nix "environment" (I guess not a "nix shell" anymore? what's the terminology here?).

Why is that? I had thought that `nix develop -i` should be *reasonably* close to `nix-shell --pure`, and that my `~/.cargo/config` shouldn't even be picked up.

Should I be using something else for highly reproducibility / pure-ness with nix flakes?
