From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outline: init at 0.65.2
Date: Wed, 17 Aug 2022 06:05:58 +0000
Message-ID: <161805.rc947485316@nixpkgs.nixlore.dev>
In-Reply-To: <161805.rc947429751@nixpkgs.nixlore.dev>
References: <161805@nixpkgs.nixlore.dev> <161805.rc947429751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161805#discussion_r947485316
X-GitHub-Login: yrd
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

Okay good, because that would have been weird ^^
Systemd should create `/run/outline` for us and even bind-mount it if required
