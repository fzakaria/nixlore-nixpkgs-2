From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] texlive: 2022 -> 2023
Date: Mon, 27 Mar 2023 19:08:38 +0000
Message-ID: <222142.c1485721401@nixpkgs.nixlore.dev>
In-Reply-To: <222142@nixpkgs.nixlore.dev>
References: <222142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222142#issuecomment-1485721401
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think it's worth doubling the requests and risking hash mismatches.

Actually, files with the same names are guaranteed to have the same hash, since any change to the files will cause a bump in revision number (source https://tug.org/pipermail/tex-live/2021-June/047098.html). This is not true of course for `texlive.tlpdb.xz` itself, but that's the only exception. So using CTAN before texlive.info is workable in theory. I guess we'd need some statistics about how many packages change, on average, to decide whether it's really worth it.
