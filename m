From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: add zfsPatches attribute
Date: Sun, 15 Aug 2021 08:34:23 +0000
Message-ID: <134118.rc689053236@nixpkgs.nixlore.dev>
In-Reply-To: <134118.patch.0592635de81b@nixpkgs.nixlore.dev>
References: <134118@nixpkgs.nixlore.dev> <134118.patch.0592635de81b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134118#discussion_r689053236
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -28,7 +29,7 @@ let
>  
>    common = { version
>      , sha256
> -    , extraPatches ? []
> +    , extraPatches ? zfsPatches

How is this easier than `linuxPackages.zfs.overrideAttrs (old: { patches = old.patches ++ [ ./foo.patch ]; })`?
