From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs29: 29.1-rc1 -> 29.1
Date: Sun, 30 Jul 2023 21:50:57 +0000
Message-ID: <246169.c1657274267@nixpkgs.nixlore.dev>
In-Reply-To: <246169@nixpkgs.nixlore.dev>
References: <246169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246169#issuecomment-1657274267
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
>          specified: sha256-KYy0T/wEMEE0NdiIjzVQB1vTkmtwJGdJ0w28tLyf0sw=
>             got:    sha256-3HDCwtOKvkXwSULf3W7YgTz4GV8zvYnh2RrL28qzGKg=
> ```
> 
> @idlip While I appreciate your enthusiasm you need to apply a bit of testing before opening a PR. This is too low of an effort to meet our bar. Next time at the very least build the derivation that you want to contribute.
> 
> While not all checkboxes in the PR template are mandatory you should at least check _some_ of them.
> 
> I am going to close this one and open my own bump PR as you already state that you are unable to build anything.

TIL: The output of `nix store prefetch-file "url"` (or `nix-prefetch-url "url"`, for that matter), don't produce the same hash (assuming same encoding of the hash) as the evaluation of the derivation. It seems that `nix` does not just hash the downloaded `.tar.gz`, it first expands the archive, normalizes it, and then obtains the hash of the tree.

To sum up, there is no alternative to a) bump the version and b) run `nixos-rebuild test or switch` and obtain the expected hash from there.

Again, I'll leave up to more experienced people to comment on this.
