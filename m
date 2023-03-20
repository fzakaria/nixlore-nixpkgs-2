From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: use version info from tlpdb instead of hardcoding
Date: Mon, 20 Mar 2023 20:32:08 +0000
Message-ID: <206763.c1476891370@nixpkgs.nixlore.dev>
In-Reply-To: <206763@nixpkgs.nixlore.dev>
References: <206763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206763#issuecomment-1476891370
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think explicitly setting `frozen` (and `year` in case of the eol version) in `default.nix` and using that to generate `tlpdb.nix` would be preferable.

I agree, especially after I realised one has to set `frozen` manually to switch between snapshot and final, and that's cumbersome. We could assert they must agree either in `combine` or in `tests.texlive` (I think I prefer the latter which already has a test to check that `tlpdb.nix` is valid).
