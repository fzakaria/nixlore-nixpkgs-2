From: "RasmusRendal" <RasmusRendal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Build cmake packages directly from nix store
Date: Thu, 09 Jun 2022 14:46:12 +0000
Message-ID: <177036.c1151215705@nixpkgs.nixlore.dev>
In-Reply-To: <177036@nixpkgs.nixlore.dev>
References: <177036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177036#issuecomment-1151215705
X-GitHub-Login: RasmusRendal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `$src` usually is not a directory, only when fetchers like `fetchzip` or `fetchgit` are used.

Ah, makes sense. How about only setting `cmakeDir=$src` if `$src` is defined?

Or maybe even just having `cmakeDir="."` in the derivations which don't use fetchers, since compiling something that hasn't been fetched even might be the exception? `rg -l '[iI]nputs = .* cmake ' | xargs grep -L 'src ='` gives an approximation, which is 47 files. Some of those look like they inherit `src` frome somewhere else.
