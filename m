From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] defaultPkgConfigPackages: init
Date: Wed, 25 Jan 2023 17:39:36 +0000
Message-ID: <212282.c1403993658@nixpkgs.nixlore.dev>
In-Reply-To: <212282@nixpkgs.nixlore.dev>
References: <212282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212282#issuecomment-1403993658
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #119942

> We'd have
> 
> ```
> meta.pkg-config = [ "nix-store" "nix-expr" ];
> tests.pkg-config = makePkgConfigTest self;
> ```
> 
> and `makePkgConfigTest` can pull out `meta.pkg-config`.

That looks like it'd work, yes. It's a bit more manual than I'd like, but it's feasible, at least for the places where `self` is "available". That's probably most C/C++ packages anyway, because it's only the language-specific `mkDerivation` wrappers of which some don't support it yet.

Nonetheless, I'd like to leave that as future work. My goal here is really to get the ball rolling. I can't spend a lot of time on this.
