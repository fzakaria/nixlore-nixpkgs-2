From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Platform config improvements
Date: Sat, 28 Nov 2020 23:25:28 +0000
Message-ID: <105294.rc532118528@nixpkgs.nixlore.dev>
In-Reply-To: <105294.rc532117656@nixpkgs.nixlore.dev>
References: <105294@nixpkgs.nixlore.dev> <105294.rc532117656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105294#discussion_r532118528
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -469,17 +468,27 @@ rec {
> [...]
> +  # Deprecated 2020-11
> +  selectBySystem = system:
> +    lib.warn "`selectBySystem` is deprecated use `lib.systems.platforms.select`"
> +    select (lib.systems.elaborate { inherit system; });
> +
> +  select = platform:
> +    # x86
> +    /**/ if platform.isx86_32 then pc32

Actually the original didn’t check that for pcBase so maybe it shouldn’t matter. I guess defaulting yo pcBase if non linux is reasonable.
