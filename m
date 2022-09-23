From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrapProgram: preserve the original program filename
Date: Fri, 23 Sep 2022 19:55:12 +0000
Message-ID: <192086.c1256616968@nixpkgs.nixlore.dev>
In-Reply-To: <192086@nixpkgs.nixlore.dev>
References: <192086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192086#issuecomment-1256616968
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Introduce a `--wrapper-directory`/`--no-wrapper-directory` parameter, default to the old behavior

I like this option the most but it does not allow access to the information via nix. Maybe we should just rewrite the entire wrapper in nix code, to avoid using a not so elegant override.

> * Introduce a new `pkgs.makeWrapperV2` with a changed default and alias `makeWrapper = makeWrapperV1`. Deprecate `pkgs.makeWrapper` after the next release.

We should choose a better name suffix than V1 and V2.

> Instead, by simply moving the program to `.wrapped/original` we get rid of
> a lot of patches and ugly workaround in Nixpkgs, with no clear downsides.

That would create directories under ``/bin`` which normally is not done and I wouldn't be surprised if that backfires and something else breaks.
