From: "SohamG" <SohamG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc locales cause nixos-rebuild to fail
Date: Mon, 11 Jul 2022 20:52:44 +0000
Message-ID: <179486.c1180858865@nixpkgs.nixlore.dev>
In-Reply-To: <179486@nixpkgs.nixlore.dev>
References: <179486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179486#issuecomment-1180858865
X-GitHub-Login: SohamG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I updated my system today and still had a similar error
> 
> ```
> {"nixosVersion":"22.11pre389369.0ea7a8f1b93","nixpkgsRevision":"0ea7a8f1b939d74e5df8af9a8f7342097cdf69eb"}
> ```
> 
> When rebuilding I got
> 
> ```
> ...
> zu_ZA/ISO-8859-1 \
> Error: unsupported locales detected:
> en_US.utf8/UTF-8 \
> You should choose from the list above the error.
> error: builder for '/nix/store/8bm35l6im2xxrkl1l34895xa6z0wh3nn-glibc-locales-2.34-210.drv' failed with exit code 1
> error: 1 dependencies of derivation '/nix/store/swpviva9iprz16911mamn0bbl2ga69vv-nixos-system-nixos-22.11pre389369.0ea7a8f1b93.drv' failed to build
> ```
> 
> Full log: https://gist.github.com/vlinkz/af5b2dd1dce61202071daa0a6900f16d
> 
> I found that in my configuration I have
> 
> ```
> i18n.defaultLocale = "en_US.utf8";
> ```
> 
> as opposed to
> 
> ```
> i18n.defaultLocale = "en_US.UTF-8";
> ```
> 
> Was the naming convention changed at some point?

Can confirm, had this happen right now as I tried `nixos-rebuild` on nixpkgs/master with some changes for my PR. Changing the capitalization fixed it.
