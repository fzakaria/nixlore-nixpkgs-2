From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] buildLuaPackage: enable __structuredAttrs rocks
Date: Mon, 24 Apr 2023 14:45:16 +0000
Message-ID: <224553.c1520311276@nixpkgs.nixlore.dev>
In-Reply-To: <224553@nixpkgs.nixlore.dev>
References: <224553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224553#issuecomment-1520311276
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe you hit this because you are running out of tree lua modules

Well yes, this applies to anyone who might call or use these functions, now they rigidly only work specifically for the packages tested with. I'm under the impression that there's precedence (and expectation) that builders won't just ignore and blindly override input attrs passed by the package using them - all the code that was in place to prevent that from happening has been removed by this PR.

> There should be no need to pass a passthru anymore

`passthru` is just one of many attrs that a package may want to pass to `mkDerivation` for countless reasons - as a builder is a wrapper around `mkDerivation`, one expects it to be respected if passed.
