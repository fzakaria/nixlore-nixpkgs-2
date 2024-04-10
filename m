From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak apps can't launch the default browser
Date: Wed, 10 Apr 2024 06:42:14 +0000
Message-ID: <189851.c2046640618@nixpkgs.nixlore.dev>
In-Reply-To: <189851@nixpkgs.nixlore.dev>
References: <189851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189851#issuecomment-2046640618
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Having another likely unrelated issue, but for some reason xdg-open asks me what I want to open something in sometimes despite the fact it's defined in `mimeapps.list` :/

you'll have to narrow down that "sometimes" more precisely to make progress on this one. even with mimeapps.list, xdg-desktop-portal won't respect those associations as actual defaults [until you exercise them 3 times](https://github.com/flatpak/xdg-desktop-portal/blob/bee52ae4740a85308ee497c4d02bbd547d929364/src/open-uri.c#L55). it's only [special schemes like `http://`](https://github.com/flatpak/xdg-desktop-portal/blob/main/src/open-uri.c#L476) which can actually be defaulted in the way we think of that in nix.

i believe there's the possibility of programmatically populating the "xdg permission store" to bypass that "defaults only become defaults after 3 launches" behavior, but i haven't seen anyone do that in practice yet.
