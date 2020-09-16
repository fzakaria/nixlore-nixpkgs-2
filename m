From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Wed, 16 Sep 2020 23:36:39 +0000
Message-ID: <92708.c693721756@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-693721756
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle The headers are only required when building `freeimage`, not when building derivations that depends on `freeimage`. As for using the `src` attribute, that is not possible for `libjpeg`, since it seems that `transupp.c` (for `transupp.h`) isn't actually included in the library either! It works fine if I also include that to be built into `libjpeg.so`, but because of that obviously just using the header won't work. As for `libtiff`, one of the headers is built when building `libtiff`, so that header needs to be somehow exported from the build process. Would using `overrideAttrs` be preferred?
