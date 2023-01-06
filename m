From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nova-filters: migrate to scons_latest
Date: Fri, 06 Jan 2023 13:11:52 +0000
Message-ID: <209248.rc1063424024@nixpkgs.nixlore.dev>
In-Reply-To: <209248.rc1063417947@nixpkgs.nixlore.dev>
References: <209248@nixpkgs.nixlore.dev> <209248.rc1063417947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209248#discussion_r1063424024
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/nova-filters/default.nix b/pkgs/applications/audio/nova-filters/default.nix
> @@ -9,20 +9,22 @@ stdenv.mkDerivation {
> [...]
> -    # remove TERM:
> -    sed -i -e '4d' SConstruct
> -    sed -i "s@mfpmath=sse@mfpmath=sse -I ${boost.dev}/include@g" SConstruct
> -    sed -i "s@ladspa.h@${ladspaH}/include/ladspa.h@g" filters.cpp
> -    sed -i "s@LADSPA_HINT_SAMPLE_RATE, 0, 0.5@LADSPA_HINT_SAMPLE_RATE, 0.0001, 0.5@g" filters.cpp
> -    sed -i "s/= check/= detail::filter_base<internal_type, checked>::check/" nova/source/dsp/filter.hpp
> +    # remove TERM and Options:
> +    sed -i -e '4d;7,17d' SConstruct

The package was from 2008 and never updated, so this should be fine...
