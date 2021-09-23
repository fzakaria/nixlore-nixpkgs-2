From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Firejail module: exposed wrappedBins
Date: Thu, 23 Sep 2021 14:37:16 +0000
Message-ID: <129700.c925876790@nixpkgs.nixlore.dev>
In-Reply-To: <129700@nixpkgs.nixlore.dev>
References: <129700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129700#issuecomment-925876790
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the motivation was to be able to use the wrapped binary elsewhere (mainly in `makeDesktopItem` or to edit an existing deskop item). 

However, I think a better solution would be to expose this as function in all-packages (ie a function which wraps a program with firejail). Though something feels a bit wrong with this approach as it would require that [the firejail wrapper](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/firejail.nix#L84) be enabled in order for this function to work properly.

Side note: Is there any reason in particular why the firejail package is both added to systemPackages and the security wrapper?
