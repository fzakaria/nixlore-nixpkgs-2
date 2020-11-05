From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Thu, 05 Nov 2020 11:48:13 +0000
Message-ID: <102347.c722328524@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-722328524
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > IIRC, there was already 5.12 and 5.14 likely to be present, or did you mean 5.15 in addition to this?
> > 
> > 
> > There should only have been Qt 5.14 if you install the KDE PIM suite, which is unavoidable because KDE PIM depends on the newer Qt. The desktop alone only depended on Qt 5.12, but now it depends on both Qt 5.12 and Qt 5.15.
> 
> Do you have an example?

Do I have an example of... the default Plasma install depending on Qt 5.12 and Qt 5.15? Yes: Dolphin and Konsole are part of the default installation and are now built with Qt 5.15.

> Let's take as an example `okteta`...

> It builds, but it was using qtbase 5.15 but other qt libraries from kde attrsets built with qt5.14. So should it also use qt5.14? Just because it's inputs are by default built with qt5.14? What is the casual maintainer of it is expected to do?

I introduced `libsForQt5.callPackage` so that maintainers don't have to worry about this. Every library is built with every available version of Qt. If a package gets all its Qt dependencies through this mechanism, then the situation you're describing won't happen _unless_ there is a bug, such as a dependency that does not follow the instructions in [the manual](https://nixos.org/manual/nixpkgs/stable/#sec-language-qt) for adding Qt libraries to Nixpkgs. I expect bugs to be reported so that they can be fixed. I certainly don't want the obscure override you describing.

In this specific case, I expect Okteta to be built with Qt 5.15. The dependencies which are incorrectly pinned to Qt 5.14 should be unpinned. If the maintainer isn't comfortable un-pinning the dependencies themselves, I hope they will open a bug report about the incorrectly pinned libraries and tag the maintainers.
