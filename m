From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hashedMirrors are trusted return correct data
Date: Sat, 05 Jun 2021 15:15:28 +0000
Message-ID: <125792.c855254130@nixpkgs.nixlore.dev>
In-Reply-To: <125792@nixpkgs.nixlore.dev>
References: <125792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125792#issuecomment-855254130
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Efficiency: I can't see the reference, but as I see it the problem is that for generic fixed-output derivations Nix guarantees the hash of the result (whatever the builder does).  Therefore it has to compute the hash itself after the builder finishes.  Therefore if you want to do any action (like fallback on wrong hash) inside the builder itself, you need to compute the hash twice (at least).
