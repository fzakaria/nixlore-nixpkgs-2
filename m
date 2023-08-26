From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Add declarationPositions
Date: Sat, 26 Aug 2023 15:35:59 +0000
Message-ID: <249243.c1694387102@nixpkgs.nixlore.dev>
In-Reply-To: <249243@nixpkgs.nixlore.dev>
References: <249243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249243#issuecomment-1694387102
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think it would be great to have a `mkOption` argument

+1

Something along the lines of

`{ pos ? unsafeGetAttrPos args "description", /*...*/ }: { inherit pos; /* ... */ }` could do the job in `mkOption` I suppose.

It could be set explicitly in `mkRe*` and `mkEnableOption`.

I'd expect that to cover almost everything. I don't find enforcement of positions particularly important. Might even be unproductive for module authors, if it's even relevant at all.
