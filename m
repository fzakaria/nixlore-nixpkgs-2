From: "Hjdskes" <Hjdskes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Foundationdb: package 7.1.26
Date: Wed, 08 Feb 2023 16:33:28 +0000
Message-ID: <215336.rc1100394008@nixpkgs.nixlore.dev>
In-Reply-To: <215336.patch.73ca83e965a2@nixpkgs.nixlore.dev>
References: <215336@nixpkgs.nixlore.dev> <215336.patch.73ca83e965a2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215336#discussion_r1100394008
X-GitHub-Login: Hjdskes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/foundationdb/cmake.nix b/pkgs/servers/foundationdb/cmake.nix
> @@ -58,18 +64,22 @@ let
> [...]
>            ];
>  
>          inherit patches;
>  
> -        # fix up the use of the very weird and custom 'fdb_install' command by just
> -        # replacing it with cmake's ordinary version.
> -        postPatch = ''
> -          for x in bindings/c/CMakeLists.txt fdbserver/CMakeLists.txt fdbmonitor/CMakeLists.txt fdbbackup/CMakeLists.txt fdbcli/CMakeLists.txt; do

There are more files using `fdb_install` now, but instead of updating this snippet it seems that we don't need to patch this at all?
