From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim's checkhealth returns an error for perl
Date: Thu, 12 Aug 2021 15:17:57 +0000
Message-ID: <132368.c897727306@nixpkgs.nixlore.dev>
In-Reply-To: <132368@nixpkgs.nixlore.dev>
References: <132368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132368#issuecomment-897727306
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context, this is the exact error, which I can reproduce locally with `:checkhealth`
```
## Perl provider (optional)
  - ERROR: perl provider error:
    - ADVICE:
      - "Neovim::Ext" cpan module is not installed
```

I don't think it was ever there, but I may be wrong.

It seems that to make this work we'd need to make a `perl` environment with `Neovim::Ext` package available to the executable at runtime.

I believe that would mean we should package https://github.com/jacquesg/p5-Neovim-Ext, which has not been updated in almost a year (last commit in `master` is dated Sep 6, 2020 https://github.com/jacquesg/p5-Neovim-Ext/commit/44e0b15b65a32397d2e77cbd59f2591935787f0f), which may or may not mean it is abandoned.

There are also quite a few issues upstream about this particular warning https://github.com/neovim/neovim/issues/15130 https://github.com/neovim/neovim/issues/15006 (more in history)

Given the above and the fact that there indeed were no complains about this I lean towards saying that the this is not worth doing at this point of time, especially given that modern neovim plugins are encouraged to use lua or other scripting languages, which are already there.

If you insist that we indeed need it, probably we should implement it in the same way as python or node is handled already in the derivation, so this would be an opt-in `withPerl` with a possible `perlPackages`. 

@teto you probably have the most context here, maybe you could give some insights here?
