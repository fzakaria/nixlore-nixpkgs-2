From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error building system when adding services.xserver.enable=true
Date: Tue, 31 Aug 2021 07:21:40 +0000
Message-ID: <136224.c908969926@nixpkgs.nixlore.dev>
In-Reply-To: <136224@nixpkgs.nixlore.dev>
References: <136224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136224#issuecomment-908969926
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is https://github.com/NixOS/nixpkgs/pull/133303 which was supposedly [already fixed](https://github.com/NixOS/nixpkgs/commit/9e8fcb0184170a97b4d0a933783bd7c83aff2ab2) but is not yet in `nixpkgs-unstable` and friends. Building just the `xorg.fontcursormisc` derivation won't reproduce the issue since this happens by virtue of a NixOS module which will try to add default fonts (and something cursor related) when, among other things, `xserver.enable = true`.
