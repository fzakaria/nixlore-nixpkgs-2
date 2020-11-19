From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] python3Packages.pyobjc: Reinit
Date: Thu, 19 Nov 2020 00:59:30 +0000
Message-ID: <102306.c730053848@nixpkgs.nixlore.dev>
In-Reply-To: <102306@nixpkgs.nixlore.dev>
References: <102306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102306#issuecomment-730053848
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @thefloweringash How are darwin-stubs supposed to work when I need to add new frameworks.

The stubs generator only contains the frameworks required by nixpkgs, which does present a problem when adding new frameworks. I've opened https://github.com/NixOS/darwin-stubs/pull/2 to add the remaining frameworks.

> Also this python package does not work correctly with tbd I think and requires the line removed here [3456ef6?w=1#diff-c4d8bbc3261c329aad6d37bf66765868a01dcf4b838d8622d16959d8597ebed8L97](https://github.com/NixOS/nixpkgs/commit/3456ef6f300d3882890d09f1fd91d39baaf986c4?w=1#diff-c4d8bbc3261c329aad6d37bf66765868a01dcf4b838d8622d16959d8597ebed8L97). Any advice How to fix that correct?

I'll have to look into this. Hopefully the package will handle the lack of framework files on disk, since it's required to support Big Sur.
