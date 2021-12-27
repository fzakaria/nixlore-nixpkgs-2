From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add settings option
Date: Mon, 27 Dec 2021 20:05:08 +0000
Message-ID: <152029.c1001723649@nixpkgs.nixlore.dev>
In-Reply-To: <152029@nixpkgs.nixlore.dev>
References: <152029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152029#issuecomment-1001723649
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've now added `services.adguardhome.mutableSettings` as an option. If it is `true` (default), we allow changes from the web interface to persist between restarts by choosing the `yaml-merge` path in `preStart`. Otherwise, we always override the configuration on service start.
> 
> @rhoriguchi Let me know if this is sufficient for you.
> 
> @lunik1 I think adding a configurable path would complicate things a lot, as we need to consider whether merging/overriding should happen at all if that configuration is set. I'm also unsure whether the minimal isolation provided by systemd would require some attention for arbitrary config paths.
> 
> But it appears that when having multiple `--config` arguments, only the last one is considered (at least with 1-2 quick'n'dirty tests in a `nix-shell`). I don't know whether this should be documented somewhere, but it might be sufficient for the "mutable config, not controlled by nix, and backups somewhere else"-usecase from the other PR, as it allows overriding the config path without problems (not even a warning). The module already provides `extraArgs`, so the user should be able to do this easily.
> 
> Please let me know what you think.

Thank you for adding the option. This is perfect, that way you can ensure that the config is always the same after a restart. 

I don't really see a reason to add a path since the `settings` options just creats a file and if someone wants to use a config file, they can just read the yaml and input it to the `settings` option. Also I agree, being able to add a path might cause some strange behavior, for example `adguardhome` is not able to read or write to the file. Also through the `checkPhase` the config file is always valid, which is an added benefit of doing it this way.
