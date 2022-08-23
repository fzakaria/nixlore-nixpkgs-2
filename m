From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Tue, 23 Aug 2022 16:05:07 +0000
Message-ID: <175649.c1224282315@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1224282315
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I built git and (with the flag enabled) it seems the relro hardening flags are not properly passed through.

(Doing more testing as well...)

Edit: also checked:

- zlib: no changes to the output
- bash: same, relro seems affected as well([bash-diffoscope.zip](https://github.com/NixOS/nixpkgs/files/9410426/bash-diffoscope.zip))
- mesa: doesn't build at all and seems to be configured differently (but I guess that might be expected). Not sure how to easily fix that, may be related to NIX_CFLAGS_COMPILE maybe?
