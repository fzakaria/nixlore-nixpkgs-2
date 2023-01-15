From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: include a substitutable copy of the manual
Date: Sun, 15 Jan 2023 22:14:15 +0000
Message-ID: <210966.c1383267071@nixpkgs.nixlore.dev>
In-Reply-To: <210966@nixpkgs.nixlore.dev>
References: <210966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210966#issuecomment-1383267071
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, here's what I've discovered:

- `isoImage` and friends do not actually make the manuals differ, because they're not included in the base modules (`module-list.nix`) and `includeAllModules` is off by default.
- for the manual to be a cache miss on the ISO,
  - it must not be cached in cache.nixos.org, which can happen if the ISO is built from an old revision
  - AND it must not be included in the ISO, which happens when `documentation.doc.enable` is `false`, which is the case since https://github.com/NixOS/nixpkgs/pull/173661

So it seems like the obvious fix for the ISO is to reënable `documentation.doc.enable` in https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix.

Not sure about the tests.
