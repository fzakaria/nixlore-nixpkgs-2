From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treewide: Start to break up static overlay
Date: Sun, 20 Dec 2020 14:45:06 +0000
Message-ID: <107238.c748616994@nixpkgs.nixlore.dev>
In-Reply-To: <107238@nixpkgs.nixlore.dev>
References: <107238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107238#issuecomment-748616994
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1 on having a standard way of querying whether a package should build static/shared libaries and static/dynamic executables, but:

> @matthewbauer suggested
> 
> > I'm not sure if I exactly like "isStatic". Probably a better name is isStaticLibraries and isStaticBinaries for each of the stdenv adapters.

I heavily agree with this.

I think `isStatic` is not enough, and not a good name. For my use case (building static Haskell executables), I (and some others, see #61575) need packages to build:

* static libraries (`.a` files)
* dynamic libraries as well (`.so` files) so that TemplateHaskell can load them
* I do not need them to build static executables (e.g. I don't need a statically linked `curl` exe; that just makes it more complicated)

Others want only `.a` (`.so` being absent), and again others want static executables.

**These multiple choices cannot be expressed with a single `isStatic` bool.**

Consequently, I think that the

> `, enableShared ? !stdenv.hostPlatform.isStatic`

proposed in this PR, is not good, and that **we should rather have names like `buildStaticLibs`, `buildSharedLibs`** (which can be used in any combination, except perhaps `false`/`false` because then we would not build anything), and `buildStaticExes`.
