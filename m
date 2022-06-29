From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poac: init at 0.4.1
Date: Wed, 29 Jun 2022 02:25:41 +0000
Message-ID: <178258.c1169463898@nixpkgs.nixlore.dev>
In-Reply-To: <178258@nixpkgs.nixlore.dev>
References: <178258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178258#issuecomment-1169463898
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @AndersonTorres On Linux, is there any way to use [`FetchContent`](https://cmake.org/cmake/help/latest/module/FetchContent.html) (internally executing `git clone`) of CMake?
> 

Unfortunately, nope.

Nix is very strict on this issue. Any network access is blocked when building.

Usually those things are fixed up by a junction of techniques;

- patching all code that eventually fetches things from internet (removing it or substituting by dummy code)
- emulating those downloads (basically by using the `fetch...` functions from Nixpkgs and moving the corresponding outputs to the expected places)
