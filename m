From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: add `package` option
Date: Thu, 17 Aug 2023 01:11:30 +0000
Message-ID: <248390.rc1296574421@nixpkgs.nixlore.dev>
In-Reply-To: <248390.rc1293733670@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev> <248390.rc1293733670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390#discussion_r1296574421
X-GitHub-Login: jian-lin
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

> This will need meta.mainProgram to be set in picom-next in order for the option to be useful. I can do that as part of this PR or separately.

FYI, I have made https://github.com/NixOS/nixpkgs/pull/249658 to fix the way picom-next adds meta.maintainers.
