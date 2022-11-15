From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perf-linux: clean up code
Date: Tue, 15 Nov 2022 15:55:05 +0000
Message-ID: <201311.rc1022970606@nixpkgs.nixlore.dev>
In-Reply-To: <201311.patch.5b3eccd1086c@nixpkgs.nixlore.dev>
References: <201311@nixpkgs.nixlore.dev> <201311.patch.5b3eccd1086c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201311#discussion_r1022970606
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/perf/default.nix b/pkgs/os-specific/linux/kernel/perf/default.nix
> @@ -127,10 +114,9 @@ stdenv.mkDerivation {
>    then [ libbfd libopcodes ]
>    else [ libbfd_2_38 libopcodes_2_38 ])
>    ++ lib.optional withGtk gtk2
> -  ++ (if (lib.versionAtLeast kernel.version "4.19") then [ python3 ] else [ python2 ])

Only builds on kernel 5.0+. Older ones have already marked as broken.
