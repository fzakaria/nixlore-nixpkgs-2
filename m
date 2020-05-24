From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.x11.videoDrivers: Don't include vmware driver on non-x86 platforms
Date: Sun, 24 May 2020 11:11:30 +0000
Message-ID: <88718.rc429625197@nixpkgs.nixlore.dev>
In-Reply-To: <88718.rc429602022@nixpkgs.nixlore.dev>
References: <88718@nixpkgs.nixlore.dev> <88718.rc429602022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88718#discussion_r429625197
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -246,7 +246,11 @@ in
>        videoDrivers = mkOption {
>          type = types.listOf types.str;
>          # !!! We'd like "nv" here, but it segfaults the X server.
> -        default = [ "radeon" "cirrus" "vesa" "vmware" "modesetting" ];
> +        default =
> +          [ "radeon" "cirrus" "vesa" ]
> +          ++ lib.optional (pkgs.stdenv.hostPlatform.isx86_32 || pkgs.stdenv.hostPlatform.isx86_64) "vmware"

this can also be simplified with `pkgs.stdenv.hostPlatform.isx86` - I doubt `x86_128-linux` will come any time soon ;-)
