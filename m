From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Sat, 24 Apr 2021 09:15:26 +0000
Message-ID: <120440.rc619633433@nixpkgs.nixlore.dev>
In-Reply-To: <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.patch.762be5c86d51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r619633433
X-GitHub-Login: andir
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

Why? Failures in configuration should become obvious. Restarting a software that fails is like ignoring that it segfaults 50% of the time during startup. It is a bug that must be fixed.
