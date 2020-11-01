From: "luc65r" <luc65r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add fetcher: fetchFromSourcehut
Date: Sun, 01 Nov 2020 12:27:22 +0000
Message-ID: <102225.c720080756@nixpkgs.nixlore.dev>
In-Reply-To: <102225@nixpkgs.nixlore.dev>
References: <102225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102225#issuecomment-720080756
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps an FQDN override

This is already implemented: `domain ? "sr.ht"`. `domain` may not be the best name for it, but it's called like that in the gitlab fetcher.

> on SourceHut the discussion is ongoing on what the organisation (user group) prefix will be

Thanks for the information!
I think there are two solutions to that.
- we add `group ? false` to the args and swap `~` to whatever it will be (like `+` or `^`) if `group` is `true`.
Usage example with git.sr.ht/^sourcehut/core.sr.ht (or git.sr.ht/+sourcehut/core.sr.ht):
```nix
src = fetchFromSourcehut {
  owner = "sourcehut";
  group = true;
  repo = "core.sr.ht";
  rev = ...;
  sha256 = ...;
};
```
- we default `owner` and `group` to `null` and use the one that is not `null` with the correct prefix.
```nix
src = fetchFromSourcehut {
  group = "sourcehut";
  repo = "core.sr.ht";
  rev = ...;
  sha256 = ...;
};
```
Usage example with git.sr.ht/~sourcehut/core.sr.ht in both cases:
```nix
src = fetchFromSourcehut {
  owner = "sourcehut";
  repo = "core.sr.ht";
  rev = ...;
  sha256 = ...;
};
```
