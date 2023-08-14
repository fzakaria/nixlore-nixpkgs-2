From: "keysmashes" <keysmashes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/picom: add `package` option
Date: Mon, 14 Aug 2023 16:56:47 +0000
Message-ID: <248390.rc1293733670@nixpkgs.nixlore.dev>
In-Reply-To: <248390.patch.e0fad0515b78@nixpkgs.nixlore.dev>
References: <248390@nixpkgs.nixlore.dev> <248390.patch.e0fad0515b78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248390#discussion_r1293733670
X-GitHub-Login: keysmashes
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

This will need `meta.mainProgram` to be set in `picom-next` in order for the option to be useful. I can do that as part of this PR or separately.
