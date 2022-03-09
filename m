From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platforms.nix: use {} on failed detection instead of silently assuming pc
Date: Wed, 09 Mar 2022 03:33:20 +0000
Message-ID: <161156.rc822258911@nixpkgs.nixlore.dev>
In-Reply-To: <161156.patch.006c38fa5353@nixpkgs.nixlore.dev>
References: <161156@nixpkgs.nixlore.dev> <161156.patch.006c38fa5353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161156#discussion_r822258911
X-GitHub-Login: Ericson2314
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

Only `linux-kernel`, `gcc`, and `rustc` currently. It is unclear if we should even do those together. This file probably should be split up so we have separate auto-detectors for each of those.
