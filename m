From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/syncoid: enable N:N dataset mappings
Date: Sat, 30 Sep 2023 23:58:15 +0000
Message-ID: <236729.rc1342021175@nixpkgs.nixlore.dev>
In-Reply-To: <236729.rc1329627724@nixpkgs.nixlore.dev>
References: <236729@nixpkgs.nixlore.dev> <236729.rc1329627724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236729#discussion_r1342021175
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/syncoid.nix b/nixos/modules/services/backup/syncoid.nix
> @@ -89,6 +26,16 @@ in
>  
>      package = lib.mkPackageOptionMD pkgs "sanoid" {};
>  
> +    nftables.enable = mkEnableOption (lib.mdDoc ''
> +      nftables integration.

Thanks for the clarifying description.
I've not renamed `enable` to `maintainUidSet` though, because IIRC there's a pattern throughout NixOS where integration into other services is just an unspecific `enable`.
