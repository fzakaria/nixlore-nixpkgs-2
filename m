From: "Forkk" <Forkk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MultiMC package violates trademark requirements
Date: Thu, 29 Jul 2021 19:22:57 +0000
Message-ID: <131983.c889398357@nixpkgs.nixlore.dev>
In-Reply-To: <131983@nixpkgs.nixlore.dev>
References: <131983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131983#issuecomment-889398357
X-GitHub-Login: Forkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This package was updated only a month ago, and is already outdated, as the latest versions of the game require a newer version of Java.
> 
> This package deliberately allows the user to select between jdk 16 and jdk 8 and prefers jdk 16 by default, not sure what you're trying to imply here.

My apologies, I seem to have misread the package here. It was just meant to be an example of the sorts of third party changes that can break this software with little to no warning.

> Automatic updaters are against the very spirit of pinned dependencies and should never be included in nixpkgs unless the software being packaged's autoupdater cannot be disabled and has to be worked around (i.e. steam).

As a Nix user myself, I understand the benefits of pinned dependencies for most software, but most software does not rely on third parties such as Mojang and various mod loaders. You cannot pin Minecraft, or Forge, or Fabric, and so you cannot prevent them from changing and breaking this software you have pinned at a specific version. By doing so, you are only making it *less* reliable, which is counter to one of Nix's core goals.

> Like I said, I am open to re-branding the package if I don't have to maintain a non-trivial patch to do so. Until then, we will proceed by disabling binary caching and comply with the Apache 2.0 license terms.

Work is already underway to make this easier, so if this is the way you'd like to proceed, hopefully it will be made easy soon.

Apologies if I came on a bit strong here, I just wanted to clarify what I view as a somewhat unique situation that MultiMC has been in for its entire existence. The software works or breaks at the whims of third parties like Mojang, and because of this, we prefer to not have outdated versions in common use.
