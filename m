From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: add `package` option
Date: Mon, 14 Aug 2023 17:52:46 +0000
Message-ID: <248390.rc1293791031@nixpkgs.nixlore.dev>
In-Reply-To: <248390.rc1293733670@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev> <248390.rc1293733670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390#discussion_r1293791031
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/picom.nix b/nixos/modules/services/x11/picom.nix
> @@ -301,13 +303,13 @@ in {
>        };
>  
>        serviceConfig = {
> -        ExecStart = "${pkgs.picom}/bin/picom --config ${configFile}";
> +        ExecStart = "${getExe cfg.package} --config ${configFile}";

It seems this https://github.com/NixOS/nixpkgs/blob/100a1550b0e7a64b960c625b656f9229bdef5f87/pkgs/applications/window-managers/picom/picom-next.nix#L32 overrides the meta.mainProgram because it's not recursively updating?
