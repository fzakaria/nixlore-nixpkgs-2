From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/thelounge: add plugins option
Date: Sat, 01 Jan 2022 07:15:08 +0000
Message-ID: <153038.rc777088838@nixpkgs.nixlore.dev>
In-Reply-To: <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
References: <153038@nixpkgs.nixlore.dev> <153038.patch.0028d75b1c91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153038#discussion_r777088838
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/thelounge.nix b/nixos/modules/services/networking/thelounge.nix
> @@ -50,23 +61,35 @@ in {
> [...]
> +    users.groups.thelounge = { };
>      systemd.services.thelounge = {
>        description = "The Lounge web IRC client";
>        wantedBy = [ "multi-user.target" ];
> -      preStart = "ln -sf ${pkgs.writeText "config.js" configJsData} ${dataDir}/config.js";
> +      preStart = ''
> +        ln -sf ${pkgs.writeText "config.js" configJsData} ${dataDir}/config.js
> +      '';

I'll probably revert this since it's just one command.
