From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asterisk: 16.29.0 -> 16.30.0, 18.15.0 -> 18.16.0, 19.7.0 -> 19.8.0, 20.0.0 -> 20.1.0
Date: Mon, 23 Jan 2023 17:04:38 +0000
Message-ID: <210690.c1400681416@nixpkgs.nixlore.dev>
In-Reply-To: <210690@nixpkgs.nixlore.dev>
References: <210690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210690#issuecomment-1400681416
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole thing is bit weird from our PoV, they have a bunch of patches (including some of the security patches) they apply on top of the source: https://github.com/asterisk/asterisk/tree/20.1.0/third-party/pjproject/patches

Fetching the pjproject source from the asterisk/third-party repo is done via some Makefile magic in the build process:
https://github.com/asterisk/asterisk/blob/20.1.0/third-party/pjproject/Makefile.rules#L9
https://github.com/asterisk/asterisk/blob/20.1.0/third-party/Makefile.rules#L57-L61
