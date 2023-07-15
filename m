From: "nrhtr" <nrhtr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonflydb: 0.1.0 -> 1.6.1; fix build
Date: Sat, 15 Jul 2023 08:40:39 +0000
Message-ID: <243300.rc1264361559@nixpkgs.nixlore.dev>
In-Reply-To: <243300.rc1263663223@nixpkgs.nixlore.dev>
References: <243300@nixpkgs.nixlore.dev> <243300.rc1263663223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243300#discussion_r1264361559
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

I had a go, but wasn't able to get it working. I think it will also be likely to break with updates because it references an internal struct in mimalloc.

However, I fixed both reflex and the abseil (neither are patched) dependencies to at least use the sources in nixpkgs. Probably it would be even better to patch the build to autodiscover these libraries rather than "fake download" and build the sources, but I don't know cmake well enough to do that.
