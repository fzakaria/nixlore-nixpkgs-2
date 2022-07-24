From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: fixes following PR 181010
Date: Sun, 24 Jul 2022 15:30:14 +0000
Message-ID: <181971.rc928275218@nixpkgs.nixlore.dev>
In-Reply-To: <181971.patch.a0a50e064857@nixpkgs.nixlore.dev>
References: <181971@nixpkgs.nixlore.dev> <181971.patch.a0a50e064857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181971#discussion_r928275218
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/xrootd/default.nix b/pkgs/tools/networking/xrootd/default.nix
> @@ -16,6 +16,9 @@
>  , voms
>  , zlib
>  , enableTests ? true
> +  # If not null, the builder will
> +  # move "$out/etc" to "$out/etc.orig" and symlink "$out/etc" to externalEtc.
> +, externalEtc ? "/etc"

This non-null default is setup to work on non-nixos, correct?
