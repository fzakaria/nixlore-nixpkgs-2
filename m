From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: add alderlake support
Date: Sun, 11 Jun 2023 13:02:00 +0000
Message-ID: <237167.rc1225808476@nixpkgs.nixlore.dev>
In-Reply-To: <237167.rc1225799419@nixpkgs.nixlore.dev>
References: <237167@nixpkgs.nixlore.dev> <237167.rc1225799419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237167#discussion_r1225808476
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/architectures.nix b/lib/systems/architectures.nix
> @@ -55,6 +56,7 @@ rec {
>      cascadelake    = [ "skylake-avx512" ] ++ inferiors.cannonlake;
>      cooperlake     = [ "cascadelake"    ] ++ inferiors.cascadelake;
>      tigerlake      = [ "icelake-server" ] ++ inferiors.icelake-server;
> +    alderlake      = [ "syklake"        ] ++ inferiors.tigerlake;

Sorry for the typo. It should be `[ "skylake" ] ++ inferiors.skylake`.

However I noticed that according to [gcc document](https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html), there exist instructions supported by all old cpus (from westmere to tigerlake) but not supported by alderlake, such as `CX16`. I am not an expert in CPU nor nixpkgs, should alderlake be a superior CPU of skylake in such conditions, or should alderlake be a superior CPU of none of old series?
