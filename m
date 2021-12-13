From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Mon, 13 Dec 2021 19:58:08 +0000
Message-ID: <138386.rc768078068@nixpkgs.nixlore.dev>
In-Reply-To: <138386.patch.c2192ed77ae5@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.patch.c2192ed77ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r768078068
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

Where did these values come from? Experimentation? Upstream documentation? How do we have confidence this won't break existing installs?
