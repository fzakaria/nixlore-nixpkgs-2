From: "cab404" <cab404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Wed, 17 Aug 2022 04:19:41 +0000
Message-ID: <161805.rc947435759@nixpkgs.nixlore.dev>
In-Reply-To: <161805.rc947429751@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.rc947429751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r947435759
X-GitHub-Login: cab404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
> @@ -0,0 +1,777 @@
> [...]
> +        if [ ! -s ${lib.escapeShellArg cfg.utilsSecretFile} ]; then
> +          openssl rand -hex 32 > ${lib.escapeShellArg cfg.utilsSecretFile}
> +        fi
> +
> +        # The config file is required for the CLI, the DATABASE_URL environment
> +        # variable is read by the app.
> +        ${if (cfg.databaseUrl == "local") then ''
> +          cat <<EOF >> /run/outline/database.json

Well, replacing `/run/outline` with `/tmp` works if run with `sudo -u outline`, alas for systemd it yields
```
Aug 17 08:18:53 yuna systemd[421071]: outline.service: Changing to the requested working directory failed: No such file or directory
Aug 17 08:18:53 yuna systemd[421071]: outline.service: Failed at step CHDIR spawning /nix/store/58nvfwjs5hzymlb15bl7yv5lp357pfdp-unit-script-outline-pre-start/bin/outline-pre-start: No such file or directory
░░ Subject: Process /nix/store/58nvfwjs5hzymlb15bl7yv5lp357pfdp-unit-script-outline-pre-start/bin/outline-pre-start could not be executed
```
