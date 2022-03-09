From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platforms.nix: use {} on failed detection instead of silently assuming pc
Date: Wed, 09 Mar 2022 04:31:03 +0000
Message-ID: <161156.rc822277605@nixpkgs.nixlore.dev>
In-Reply-To: <161156.rc822258911@nixpkgs.nixlore.dev>
References: <161156@nixpkgs.nixlore.dev> <161156.rc822258911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161156#discussion_r822277605
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -1,3 +1,10 @@
> +# Note: lib/systems/default.nix takes care of producing valid,
> +# fully-formed "platform" values (e.g. hostPlatform, buildPlatform,
> +# targetPlatform, etc) containing at least the minimal set of attrs
> +# required (see types.parsedPlatform in lib/systems/parse.nix).  This
> +# file takes an already-valid platform and further elaborates it with
> +# optional fields such as linux-kernel, gcc, etc.

> Only `linux-kernel`, `gcc`, and `rustc` currently.

Updated the comment to reflect that.

> This file probably should be split up so we have separate auto-detectors for each of those.

I can submit a PR for that if you like.

Should they go in three separate files?

Not having this stuff in a file named `platforms.nix` would've made it easier for me to understand what was going on.  Right now it is a bit confusing that most of the attrs in host*Platform* is determined by code in lib/*systems*, but not in *platforms*.nix.  Renaming lib/systems/ is probably too big of a change (tons of merge conflicts) but at least not having something called `platforms.nix` would prevent people from looking there expecting to find the code that builds the attrsets that eventually get assigned to {build,host,target,cross}Platform.
