From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] tsm-client: 8.1.8.0 -> 8.1.13.3 (log4j security update), other package and module fixes/improvements
Date: Mon, 13 Dec 2021 20:45:47 +0000
Message-ID: <138386.rc768108289@nixpkgs.nixlore.dev>
In-Reply-To: <138386.rc768078068@nixpkgs.nixlore.dev>
References: <138386@nixpkgs.nixlore.dev> <138386.rc768078068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138386#discussion_r768108289
X-GitHub-Login: Yarny0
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

This is derived from experimentation.  The documetation contains limited information about systemd (and the package even two service file, albeit not for the "normal" backup program), but there is no sandboxing or information about it.  You're right, there is no guarantee this won't break existing installations.

According to my experiments, a "regular" backup (covering the filesystem, up to API filesystems) works fine with these settings.  I don't expect other use-cases that are driven with this module, but I'm not sure.  On the other hand, these sandboxing settings likely only protect from bugs, not from malicious code, as the service still has to run with root privileges.  So I expect limited use, but also a low potential for harm by these changes.

If you consider these options too risky, I can drop some of them (or all) from the branch.
