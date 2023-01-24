From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Tue, 24 Jan 2023 16:37:27 +0000
Message-ID: <192197.c1402244780@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1402244780
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allowing functions in `meta.{platforms,badPlatforms}` isn't great for discoverability: `nix-env` [checks](https://github.com/NixOS/nix/blob/f233fd496db07212125696613ac085506e2be805/src/libexpr/get-drvs.cc#L200) meta attributes and will output `"platforms": null` if platforms contains a function, which in turn means that the package will have no platforms listed on search.nixos.org.

Can `isStatic` be made into a *pattern* instead? We still have to figure out how to display those but at least this wouldn't kill the whole attribute.

In any case I think the documentation for `lib.meta.platformMatch` should mention that using functions there is discouraged.
