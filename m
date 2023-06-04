From: "gucci-on-fleek" <gucci-on-fleek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-bin regression update
Date: Sun, 04 Jun 2023 08:11:32 +0000
Message-ID: <235872.c1575459140@nixpkgs.nixlore.dev>
In-Reply-To: <235872@nixpkgs.nixlore.dev>
References: <235872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235872#issuecomment-1575459140
X-GitHub-Login: gucci-on-fleek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that either of these affect you.

CVE-2019-18604 was [patched upstream in October 2019](https://github.com/TeX-Live/texlive-source/commit/9216833a3888a4105a18e8c349f65b045ddb1079#diff-987e40c0e27ee43f6a2414ada73a191a), so it's automatically fixed in TL2020 and later. You appear to be using ~~TL2023~~TL2022, so you should be fine.

For CVE-2023-32700, Debian only cherry-picked 1 of the 2 necessary commits to fix the vulnerability. You [appear to be using my patch](https://github.com/NixOS/nixpkgs/blob/7285c1973d91dc4764efc2dfea077d8df0943475/pkgs/tools/typesetting/tex/texlive/bin.nix#L207-L208) which doesn't have this issue.
