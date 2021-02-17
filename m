From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Darwin platform versions
Date: Wed, 17 Feb 2021 09:50:55 +0000
Message-ID: <111988.c780437010@nixpkgs.nixlore.dev>
In-Reply-To: <111988@nixpkgs.nixlore.dev>
References: <111988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111988#issuecomment-780437010
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This ensures `MACOSX_VERSION_MIN` is set for the correct platform, but now I'm finding a significant downside. As is, x86_64-darwin uses clang 7 and aarch64-darwin uses clang 11. When cross-compiling for aarch64-darwin, `MACOSX_DEPLOYMENT_TARGET=11.0`. When clang 7 builds for the `build` platform it uses this environment variable. It's incorrect since it's for the wrong platform, and it's also an error since clang prior to 11 rejects values not starting with 10. It's easy to work around with `NIX_CFLAGS_COMPILE_FOR_BUILD` in a given package, but I'm considering adding `-mmacos-version-min` to cflags in the cc-wrapper.
