From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wine WOW builds don't support 32-bit gstreamer
Date: Tue, 20 Jun 2023 19:14:47 +0000
Message-ID: <132352.c1599367673@nixpkgs.nixlore.dev>
In-Reply-To: <132352@nixpkgs.nixlore.dev>
References: <132352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132352#issuecomment-1599367673
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shot in the dark, but maybe this is a regression upstream?

That's unlikely, otherwise we would have seen a lot of similar reports.

Turns out root of all evil is nvidia (haha, classics). I have optimus laptop / hybrid graphics (nvidia prime), yet game has never been launched on dGPU, iGPU was used instead. But for the sake of experiment I decided to completely remove nvidia from system config and did nixos-rebuild after that. Same warnings were printed, but game worked in the end!

So nvidia randomly breaks things on wineWow 8.10 and works on wineWow 8.05, no idea why.
At the same time `nix-shell -p winePackages.unstable` (pure 32-bit only wine 8.10) works fine on nvidia + intel setup.
