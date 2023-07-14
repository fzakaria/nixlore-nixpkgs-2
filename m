From: "nrhtr" <nrhtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonflydb: 0.1.0 -> 1.6.1; fix build
Date: Fri, 14 Jul 2023 16:24:41 +0000
Message-ID: <243300.rc1263916533@nixpkgs.nixlore.dev>
In-Reply-To: <243300.rc1263663223@nixpkgs.nixlore.dev>
References: <243300@nixpkgs.nixlore.dev> <243300.rc1263663223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243300#discussion_r1263916533
X-GitHub-Login: nrhtr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nosql/dragonflydb/default.nix b/pkgs/servers/nosql/dragonflydb/default.nix
> @@ -22,56 +23,100 @@
> [...]
>      repo = "dragonfly";
>      rev = "v${version}";
> -    hash = "sha256-P6WMW/n+VezWDXGagT4B+ZYyCp8oufDV6MTrpKpLZcs=";
> +    hash = "sha256-D5HVa20P8qtG8IAjWw1PFHQG7MeC9b/LFNE4djaY8jU=";
>      fetchSubmodules = true;
>    };
>  
> +  mimalloc = fetchFromGitHub {

I did try to use the (slightly newer) nixpkgs version of mimalloc. There is a small patch in dragonflydb but it applies cleanly. It then failed because some header files were moved around and so I decided to stick with this specific version. I can revisit that and patch the `#include` directives if you prefer.

I missed that re-flex was already in nixpkgs and it's the same version, so I'll fix that tomorrow.
