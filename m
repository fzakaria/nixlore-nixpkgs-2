From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expressions using `builtins.fromTOML` + `builtins.readFile` can't be evaluated on the installer image.
Date: Fri, 04 Nov 2022 10:19:42 +0000
Message-ID: <175125.c1303220143@nixpkgs.nixlore.dev>
In-Reply-To: <175125@nixpkgs.nixlore.dev>
References: <175125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175125#issuecomment-1303220143
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would this be fixed by filtering out the `refs` that *don't* appear in the string, in [`prim_readFile`](https://github.com/NixOS/nix/blob/499e99d099ec513478a2d3120b2af3a16d9ae49d/src/libexpr/primops.cc#L1533-L1548)? Are there any downsides to doing that?

Implementation-wise, this could probably reuse some code from [the reference scanner](https://github.com/NixOS/nix/blob/df552ff53e68dff8ca360adbdbea214ece1d08ee/src/libstore/references.cc).

EDIT: https://github.com/NixOS/nix/pull/7260
