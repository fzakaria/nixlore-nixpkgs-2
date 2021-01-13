From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: fix reboots after 56d7e7492cbf2d61bd570f5b0a8015040e80aae9
Date: Wed, 13 Jan 2021 00:09:15 +0000
Message-ID: <108881.rc556178267@nixpkgs.nixlore.dev>
In-Reply-To: <108881.rc554494138@nixpkgs.nixlore.dev>
References: <108881@nixpkgs.nixlore.dev> <108881.rc554494138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108881#discussion_r556178267
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -30,6 +30,8 @@ with lib;
>  
>    config = {
>  
> +    systemd.additionalUpstreamSystemUnits = optional config.boot.tmpOnTmpfs "tmp.mount";
> +
>      systemd.mounts = mkIf config.boot.tmpOnTmpfs [
>        {
>          what = "tmpfs";

Done. `where` needs to be kept, as it's a mandatory option.
