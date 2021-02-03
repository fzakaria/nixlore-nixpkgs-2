From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Wed, 03 Feb 2021 03:46:16 +0000
Message-ID: <105026.c772200788@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#issuecomment-772200788
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The branch now uses clang 11 and sets the macOS minimum version to `11.0`. Looking at the python failures, it looks like the critical property isn't the minimum target platform version but the sdk version (see [gist](https://gist.github.com/thefloweringash/e46f2d1f40a6c3ee784f250030f37947)). From my reading of the [clang ld driver](https://github.com/llvm/llvm-project/blob/43ff75f2c3feef64f9d73328230d34dac8832a91/clang/lib/Driver/ToolChains/Darwin.cpp#L2597-L2603), the sdk version can only be set by reading `SDKSettings.json` from the `-isysroot` directory. There's no `-isysroot` in nixpkgs, so this is always `0.0.0`. Consequently things linked like this see the macOS version as the compatible "10.16" value, not the desired "11.0" value.
