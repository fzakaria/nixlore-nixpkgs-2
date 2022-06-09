From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 09 Jun 2022 23:30:24 +0000
Message-ID: <172660.rc894036874@nixpkgs.nixlore.dev>
In-Reply-To: <172660.rc871704925@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.rc871704925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r894036874
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -3,9 +3,7 @@
>  let
>    generic = args: let
>      imported = import ./generic.nix args;
> -  in if lib.versionAtLeast args.version "391"
> -    && stdenv.hostPlatform.system != "x86_64-linux" then null

If I remember correctly 32bit support was dropped post version 391 which should be what this adjusts for.

I don't know if this is still necessary.
