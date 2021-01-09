From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Allow submodules to use custom `lib`/`evalModules`
Date: Sat, 09 Jan 2021 06:04:20 +0000
Message-ID: <98952.c757103027@nixpkgs.nixlore.dev>
In-Reply-To: <98952@nixpkgs.nixlore.dev>
References: <98952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98952#issuecomment-757103027
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about this again, I had the idea of just using `otherLib.types.submodule` as the type of the option, which one might expect to automatically use `evalModules` and co. from `otherLib`. However there's some gotchas (in addition to the above ones):
- It only works reliably if you make sure to use this type for *all* declarations of the same option. This is because type merging combines the types in an arbitrary order, and the first one chosen is the one that determines where the type merging function comes from.
- Some `submodule` type dependencies shouldn't come from the `otherLib`, since they're still part of the original module eval. Specifically this includes `mkOptionType`, `path.check`

So this won't work well
