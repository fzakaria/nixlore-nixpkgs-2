From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [22.05] Miscellaneous security patches/backports
Date: Mon, 22 Aug 2022 20:19:05 +0000
Message-ID: <187893.rc951875037@nixpkgs.nixlore.dev>
In-Reply-To: <187893.patch.6a8cab9c5514@nixpkgs.nixlore.dev>
References: <187893@nixpkgs.nixlore.dev> <187893.patch.6a8cab9c5514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187893#discussion_r951875037
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/sync/rsync/default.nix b/pkgs/applications/networking/sync/rsync/default.nix
> @@ -16,32 +15,33 @@
> [...]
>  , nixosTests
> +, enableCopyDevicesPatch ? false
>  }:
>  
>  let
> -  base = import ./base.nix { inherit lib fetchurl fetchpatch; };
> +  mkDerivation = if enableCopyDevicesPatch
> +    then lib.warn "enableCopyDevicesPatch in pkgs.rsync is not needed anymore" stdenv.mkDerivation

Prefer `lib.warnIf` here, which will make this entire expression simpler. Also maybe say that it's not needed because the option was added by default, so people don't think it was removed? Not sure, just a thought..
