From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive: allow substitutes for texlive packages
Date: Thu, 10 Jun 2021 16:58:19 +0000
Message-ID: <126458.c858787142@nixpkgs.nixlore.dev>
In-Reply-To: <126458@nixpkgs.nixlore.dev>
References: <126458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126458#issuecomment-858787142
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this branch was not intended to be used. We were supposed to be using the fixedHash single step unpack, but that currently requires sha512 hashes to be stripped. We stopped stripping those hashes for some reason. Probably to preserve the information to validate tarballs?

Perhaps we should instead change the condition
https://github.com/NixOS/nixpkgs/blob/576c0f0cf2b44b5f83ec3c2031a37d86da7d3233/pkgs/tools/typesetting/tex/texlive/default.nix#L132
to `fixedHash != null`?
