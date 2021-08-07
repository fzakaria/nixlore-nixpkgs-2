From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plex: allow use on non-x86 platforms
Date: Sat, 07 Aug 2021 17:54:14 +0000
Message-ID: <132963.rc684660477@nixpkgs.nixlore.dev>
In-Reply-To: <132963.rc684616784@nixpkgs.nixlore.dev>
References: <132963@nixpkgs.nixlore.dev> <132963.rc684616784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132963#discussion_r684660477
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -23,7 +23,9 @@
>  
>  let
>    is64Bit = stdenv.hostPlatform.parsed.cpu.bits == 64;

still used https://github.com/NixOS/nixpkgs/blob/03c89f438e22cf0d0d22b882c2fe00faee18b72b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix#L111

I tried doing `inherit (stdenv.hostPlatform) is64Bit`, however, that seems to be broken on aarch64-linux
