From: "nmattia" <nmattia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niv: only build the executable
Date: Thu, 17 Dec 2020 10:25:59 +0000
Message-ID: <106906.c747351452@nixpkgs.nixlore.dev>
In-Reply-To: <106906@nixpkgs.nixlore.dev>
References: <106906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106906#issuecomment-747351452
X-GitHub-Login: nmattia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes indeed. Looks like adding `.bin` or `getBin` doesn't help much. Someone will need to figure out what's happening in `haskell.lib.justStaticExecutables`, maybe it's interfering with `enableSeparateBinOutput`. Won't have time to investigate until next week, for now I'll revert: https://github.com/NixOS/nixpkgs/pull/107091

CC @zimbatm
