From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keyleds: init at unstable-2021-04-08
Date: Fri, 24 Mar 2023 21:46:27 +0000
Message-ID: <222744.rc1148086344@nixpkgs.nixlore.dev>
In-Reply-To: <222744.rc1147578196@nixpkgs.nixlore.dev>
References: <222744@nixpkgs.nixlore.dev> <222744.rc1147578196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222744#discussion_r1148086344
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/keyleds/default.nix b/pkgs/applications/misc/keyleds/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "keyleds";
> +  version = "2022-07-03";
> +
> +  src = fetchFromGitHub {
> +    owner = "NicBOMB";

@wegank @GaetanLepage

> I also added a missing feature in an unreleased commit

I must have remembered to push [that commit](https://github.com/keyleds/keyleds/commit/e703b4df52fc0cd8b49247868ff795080dca615d) to the [GroupAnimator branch](https://github.com/keyleds/keyleds/compare/master...NicBOMB:keyleds:GroupAnimator). For some explanation, I planned to release an effect called GroupAnimator which would allow for a timeline based user definable animation effect which utilized the guaranteed ordering of keys provided from the configuration file to accept custom configurations. I was aiming to support pre-rendered/static and calculated/active layers, but never finished the effect code. Part of my requirements for that effect relied on the key bounds, which is where that commit is relevant.

The feature I added to the keyleds LUA API is intended to provide a bounds method for the whole [KeyDatabase](https://github.com/keyleds/keyleds/wiki/LUA-API-Reference#keydatabase). That commit allows for the effective use of individual [key bounds](https://github.com/keyleds/keyleds/wiki/LUA-API-Reference#key). Without that commit, I found that key bounds are essentially irrelevant/unusable. I have not tested that commit thoroughly, but it didn't crash when I used it. Whether it's ready for release is TBD.
