From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkRenamedOptionModule doesn't work in submodules
Date: Wed, 18 May 2022 15:35:19 +0000
Message-ID: <96006.c1130176638@nixpkgs.nixlore.dev>
In-Reply-To: <96006@nixpkgs.nixlore.dev>
References: <96006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96006#issuecomment-1130176638
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, this would be useful in https://github.com/nix-community/home-manager/blob/master/modules/misc/xdg-desktop-entries.nix where assertions are currently extracted from the submodules and shoved into top-level assertions.

I wonder if the right solution would be to desugar `mkRenamedOptionModule [ "xdg" "desktopEntries" "<name>" "extraConfig" ]` into the right thing. That way errors could show the full option path.

This probably overlaps with the more general discussion around submodule syntax, e.g. https://github.com/NixOS/nixpkgs/issues/146882#issuecomment-975663682
