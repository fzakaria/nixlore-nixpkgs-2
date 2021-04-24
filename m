From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 24 Apr 2021 16:36:50 +0000
Message-ID: <120440.rc619680470@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619633433@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619633433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r619680470
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/radicale.nix b/nixos/modules/services/networking/radicale.nix
> @@ -43,50 +54,138 @@ in
> [...]
>        wantedBy = [ "multi-user.target" ];
>        serviceConfig = {
>          ExecStart = concatStringsSep " " ([
>            "${cfg.package}/bin/radicale" "-C" confFile
>          ] ++ (
>            map escapeShellArg cfg.extraArgs
>          ));
> +        Restart = "on-failure";

> Aren't many services doing this?

A few, but it's a minority I think.

> The proper solution here is to properly configure system monitoring, using the systemd failure notification mechanisms, etc... I don't like finding out a service is down the next time I use it.

Once you configure that you can also set `Restart = "on-failure"` but the default should, like @andir said, make broken configurations obvious.
