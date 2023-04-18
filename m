From: "straight-shoota" <straight-shoota@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] crystal: 1.7 -> 1.8
Date: Tue, 18 Apr 2023 20:49:28 +0000
Message-ID: <226371.c1513777553@nixpkgs.nixlore.dev>
In-Reply-To: <226371@nixpkgs.nixlore.dev>
References: <226371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226371#issuecomment-1513777553
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure it's a good idea to keep `pcre` as a dependency for Crystal 1.8. It should not be necessary unless a package explicitly chooses to use it over `pcre2`. In that case it should be added as a dependency of that particular package, not the `crystal` package.

Also `pcre2` should not be a dependency for older releases. At the most it's useful for 1.7 because you can already opt-in to preview. But older versions have no use of `pcre2`.

About that failing spec, it's a bit hard to trace what exactly is being built there. I suppose it's a nix package for https://github.com/luckyframework/teeplate ? Do you know where that's defined?
