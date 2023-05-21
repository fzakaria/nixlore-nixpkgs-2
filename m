From: "ford-perfect" <ford-perfect@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: evdi with kernel 6.2
Date: Sun, 21 May 2023 17:56:31 +0000
Message-ID: <225178.c1556241318@nixpkgs.nixlore.dev>
In-Reply-To: <225178@nixpkgs.nixlore.dev>
References: <225178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225178#issuecomment-1556241318
X-GitHub-Login: ford-perfect
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's because of wrong CFLAGS:
`CFLAGS="-isystem./include -isystem./include/uapi -Werror -Wextra -Wall -Wno-error=missing-field-initializers -Werror=sign-compare -Wmissing-prototypes -Wstrict-prototypes -Werror=discarded-qualifiers " ma>`
in the pkg it's actually `  env.NIX_CFLAGS_COMPILE = "-Wno-error -Wno-error=sign-compare"` and I don't know why it's ignored. I posted in the [forum](https://discourse.nixos.org/t/building-evdi-for-displaylink-cflags-are-not-what-they-should-be/28299), maybe we get a response.
