From: "FlafyDev" <FlafyDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 13:38:48 +0000
Message-ID: <243448.c2102682546@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102682546
X-GitHub-Login: FlafyDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have my mac vm anymore(need to reinstall it) so I'm not sure how much I can assist with this issue currently. but I want to at least understand what the problem is.

> No, sorry, I distracted a bit from the original issue.
> The original issue, as pointed out in [#243448 (comment)](https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1646873577), is that a cache directory of flutter is written into the nix store and thus it cannot be written to.
> A fix would be to refer (symlink?) to a local folder instead.
> For Android compilation it is not used, but for iOS compilation Flutter uses this temp directory.

So flutter tries to write something to the cache directory? What does it try to write and when?

We had an issue with building to android with flutter where it tried to create gradle cache files inside the nix store and we had to patch a file to move them. (#298683) hopefully we don't need to also do it here.

If it's trying to download artifacts then it could be any of these issues:
- we are missing some artifacts in https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/flutter/artifacts/fetch-artifacts.nix so it tried to download them at runtime instead and fails.
- flutter doesn't use the correct cache directory when building for ios
- something else

And as mentioned before, another way is to make flutter use a cache directory outside of the nix store. It can be done probably, but I think it'd be better to first try keeping it in the nix store.
