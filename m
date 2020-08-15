From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: Introduce .inputDerivation for shell.nix build convenience
Date: Sat, 15 Aug 2020 22:58:19 +0000
Message-ID: <95536.c674455413@nixpkgs.nixlore.dev>
In-Reply-To: <95536@nixpkgs.nixlore.dev>
References: <95536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95536#issuecomment-674455413
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked what it would produce from the example given in my blog post
```nix
let nixpkgs = import <nixpkgs> {};
in
with nixpkgs;
with stdenv;
with stdenv.lib;
mkShell {
  name = "example-shell";
  buildInputs = [chromium];
}
```
```bash
$ nix-store -qR $(nix-build --no-out-link -I nixpkgs=/home/fmzakari/code/github.com/NixOS/nixpkgs shell.nix -A inputDerivation)  | wc -l

> 218
```
**218** is even smaller than **221** than from my blog post; (unsure if it's due to changes to the closure from HEAD on nixpkgs)

:+1:  So this looks good to me for a solution; although I really dislike the interface / discoverability.
I like that it's more thorough of a solution; especially given _multiple-outputs_.

Can we include a friendlier CLI param for `nix-shell` that performs `-A inputDerivation` ?
`nix-shell <FILE> --list-transitive-dependencies|--list-immediate-dependencies`

Also :+1: would be a matching PR in https://github.com/NixOS/nix to augment the documentation with this new option.
AFAIK only documentation resides at  https://docs.cachix.org/faq.html#is-there-a-way-to-cache-nix-shell
(ping @domenkozar )
