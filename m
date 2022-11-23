From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox: fix startup of the application
Date: Wed, 23 Nov 2022 16:43:24 +0000
Message-ID: <202518.c1325361903@nixpkgs.nixlore.dev>
In-Reply-To: <202518@nixpkgs.nixlore.dev>
References: <202518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202518#issuecomment-1325361903
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And while you're at it, would you mind changing
https://github.com/NixOS/nixpkgs/blob/1aab5c848e649f0f766f9722091bc450cae3e4e3/pkgs/tools/admin/winbox/default.nix#L20
to `fetchurl (if (wine.meta.mainProgram == "wine64") then` and dropping `use64` entirely both in the package and in `all-packages.nix`? It's probably cleaner that way ^^

Edit: and remove the `WINEARCH` line. If you want I can also open another PR once this one is in.
