From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccache: 3.4.1 -> 3.7.10
Date: Sun, 28 Jun 2020 00:30:14 +0000
Message-ID: <91589.rc446583088@nixpkgs.nixlore.dev>
In-Reply-To: <91589.patch.4ec15456b333@nixpkgs.nixlore.dev>
References: <91589@nixpkgs.nixlore.dev> <91589.patch.4ec15456b333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91589#discussion_r446583088
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/ccache/default.nix b/pkgs/development/tools/misc/ccache/default.nix
> @@ -15,12 +15,6 @@ let ccache = stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "man" ];
>  
> -  # non to be fail on filesystems with unconventional blocksizes (zfs on Hydra?)
> -  patches = [
> -    ./fix-debug-prefix-map-suite.patch
> -    ./skip-fs-dependent-test.patch
> -  ];

Since there is no comment on these patches that indicates whether they are (planned to be) upstreamed, nor where they come from, nor does the message of the commit that [added](https://github.com/NixOS/nixpkgs/commit/c24c0d560d252036e351900861d1aed050341ea1) them talk about that:

* Please comment in your commit message why these 2 patches can be removed (e.g. "implemented in version A.B.B", or even better link to ticket or release notes).
