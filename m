From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Tue, 14 Dec 2021 12:26:59 +0000
Message-ID: <138386.rc768615265@nixpkgs.nixlore.dev>
In-Reply-To: <138386.rc768078068@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.rc768078068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r768615265
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/tsm.nix b/nixos/modules/services/backup/tsm.nix
> @@ -87,16 +87,35 @@ in
> [...]
> +        # The `-se` option must come after the command.
> +        # The `-optfile` option suppresses a `dsm.opt`-not-found warning.
> +        ExecStart =
> +          "${cfgPrg.wrappedPackage}/bin/dsmc ${cfg.command} -se='${cfg.servername}' -optfile=/dev/null";
> +        LogsDirectory = "tsm-backup";
> +        StateDirectory = "tsm-backup";
> +        StateDirectoryMode = "0750";
> +        # systemd sandboxing

I think it is a good idea to keep these options. I just wanted to have some clarification on where they came from. This can bake in unstable for the next ~5 months and hopefully if there are any issues we'll catch them before the next release. Looks good :+1:
