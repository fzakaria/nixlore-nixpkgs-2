From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: systemdSupport: use lib.meta.availableOn
Date: Sun, 25 Sep 2022 05:14:29 +0000
Message-ID: <192197.c1257122245@nixpkgs.nixlore.dev>
In-Reply-To: <192197@nixpkgs.nixlore.dev>
References: <192197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192197#issuecomment-1257122245
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > systemdSupport ? systemd.meta.canBuild
> 
> > indeed, we used to have something like that. Not sure why it was removed.
> 
> I assume you mean something other than `meta.platforms` and `meta.broken`.

Ah, I see, you meant `meta.availableOn`: https://github.com/NixOS/nixpkgs/pull/114374

Please see latest push.  In particular, it was necessary for 2daa429cc3205033a0ea7164aaff2a5117551fe7 to extend `lib.meta.platformMatch` to accept predicate functions, since `isStatic` cannot be defined structurally if `pkgsStatic` is involved.
