From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: fix build
Date: Fri, 14 May 2021 11:57:34 +0000
Message-ID: <122498.c841198240@nixpkgs.nixlore.dev>
In-Reply-To: <122498@nixpkgs.nixlore.dev>
References: <122498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122498#issuecomment-841198240
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity, I don't think that `netlify-cli` would have any issues with a different `esbuild` version, considering that they only depend on it through a transitive dependency anyway.

But the installer of `esbuild` itself, in the `postInstall` script, checks the version of the binary. In other words, we could get rid of pinning the `esbuild` version but then we'd have to disable that check, which would probably require applying a patch.

So in that sense pinning `esbuild` on our side seems like the most straight forward thing at the moment.

It would be really promising if `esbuild` was just listed as a dependency that `npm2nix` would recognize. The linked issues are discussing alternative installation forms, one of which would use a newish NPM feature to explicitly declare the binary dependency so it can be handled by the outside world :earth_asia:
