From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Shrink the ZFS closure by making mail support optional
Date: Thu, 14 Jan 2021 21:49:29 +0000
Message-ID: <109345.rc557720638@nixpkgs.nixlore.dev>
In-Reply-To: <109345.rc557198736@nixpkgs.nixlore.dev>
References: <109345@nixpkgs.nixlore.dev> <109345.rc557198736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109345#discussion_r557720638
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
> @@ -431,7 +435,7 @@ in
>        };
>  
>        services.zfs.zed.settings = {
> -        ZED_EMAIL_PROG = mkDefault "${pkgs.mailutils}/bin/mail";
> +        ZED_EMAIL_PROG = mkIf cfgZED.enableMail (mkDefault "${pkgs.mailutils}/bin/mail");

Done in 01f6aee23cf6f464e2b300bf274fc31ce408d65f and b87934f6cf97d2a2eec2aa7c7fe26eb87061629d.
