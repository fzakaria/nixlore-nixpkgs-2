From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 07:49:21 +0000
Message-ID: <108022.c752879345@nixpkgs.nixlore.dev>
In-Reply-To: <108022@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#issuecomment-752879345
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does anyone know of situations where you _do_ want `cmake` to be in `buildInputs`?
> 
> Pending packages that trip up the regex:
> 
> ag -l "buildInputs.*cmake" -f pkgs

There exists maybe one but I am not aware of any right now and if a package really needs cmake in buildInputs we should comment that.

Also in the past similar things where made with pkg-config and autoReconfHook.

https://github.com/NixOS/nixpkgs/commit/531e4b80c97002a542beb8fe356177ebd66cdd8e

Having cmake and other buildTools in nativeBuildInputs is really important for cross compiling and matters there the most.

But changing all the other cmake into nativeBuildInputs could be a part two PR to get this PR merged in the next days.
