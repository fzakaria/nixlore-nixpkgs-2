From: "L-as" <L-as@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] freeimage: Unbundle dependencies, fix aarch64 support, and other fixes
Date: Mon, 04 Jan 2021 23:43:28 +0000
Message-ID: <92708.c754291371@nixpkgs.nixlore.dev>
In-Reply-To: <92708@nixpkgs.nixlore.dev>
References: <92708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92708#issuecomment-754291371
X-GitHub-Login: L-as
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed my changes, and freeimage compiles fine. transupp.c is included as part of libjpeg-turbo, but the exported symbols are weak and should not cause any issues with anything that links to it and already vendors transupp.c. transupp.h is only available in the dev_internal output.
I tried compiling imv on aarch64, but harfbuzz timed out while testing unfortunately.
