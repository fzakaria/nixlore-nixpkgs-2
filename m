From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 24 Apr 2021 14:07:42 +0000
Message-ID: <120440.rc619663844@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619633433@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619633433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r619663844
X-GitHub-Login: SuperSandro2000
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

Aren't many services doing this? I mean if it crashes it probably should restart instead of being down.
