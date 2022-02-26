From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] desktopToDarwinBundle: fix squircle icons
Date: Sat, 26 Feb 2022 09:06:10 +0000
Message-ID: <161003.c1051871079@nixpkgs.nixlore.dev>
In-Reply-To: <161003@nixpkgs.nixlore.dev>
References: <161003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161003#issuecomment-1051871079
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Okay, those look like pretty big changes. I propose we merge the work you've done so far and maybe raise separate PRs/issues for those changes?
> 
> I agree. This fixes the icon, and while fixing those other things is desirable, I don’t want to scope creep the PR. As the other things get done, PRs can be opened for them.

Agreed. I'm happy with the current diff. If a member of @NixOS/nixpkgs-committers could merge, that would be great!

> I’m a little worried about whether this could get too complicated to maintain as pure bash, but I’m hoping it’s not too bad.

I also share this concern.  I think the `MimeType` work that you have proposed above will preclude us being able to use the `plist` nix generator;  I don't like the idea of generating a plist with bash either.  The only other thing I can think of is calling nix to generate the plist as part of the build. i.e. invoking nix at build time for a package to generate the plist, but this feels like a huge hack.
