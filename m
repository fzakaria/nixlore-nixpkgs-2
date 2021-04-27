From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/radicale: add settings option
Date: Tue, 27 Apr 2021 10:49:40 +0000
Message-ID: <120440.rc621092906@nixpkgs.nixlore.dev>
In-Reply-To: <120440.rc619633433@nixpkgs.nixlore.dev>
References: <120440@nixpkgs.nixlore.dev> <120440.rc619633433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120440#discussion_r621092906
X-GitHub-Login: aanderse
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

As a general point his really assumes you run your OS as a pet and not cattle... though specifically for this service I guess that is fine because if you run this service it's almost certainly for personal use on a pet machine, so I'll mark this as resolved.
