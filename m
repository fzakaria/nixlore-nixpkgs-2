From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hashedMirrors are trusted return correct data
Date: Sat, 05 Jun 2021 13:20:30 +0000
Message-ID: <125792.c855239487@nixpkgs.nixlore.dev>
In-Reply-To: <125792@nixpkgs.nixlore.dev>
References: <125792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125792#issuecomment-855239487
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe `fetchurl` doesn't verify the certs (I'll be assuming modes with fixed hash here).

There's not much point to verify the server, except in the sub-case where people copy the hash from somewhere and make it build (and fail) to obtain the correct hash.  I'm afraid that's not too rare of "misuse", and especially with some variants (e.g. `fetchpatch`) it might even be the only comfortable way of getting the hash (as far as I know, at least).
