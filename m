From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 01 Jan 2024 20:19:56 +0000
Message-ID: <257733.rc1439080268@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1439080268
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,227 @@
> [...]
> +            server.localSourcePath = "${cfg.config.localSourcePath}"
> +
> +            server.basicAuthEnabled = ${lib.boolToString cfg.config.basicAuth.enable}
> +          ''
> +
> +          (
> +            if cfg.config.basicAuth.enable then
> +              (if builtins.isNull cfg.config.basicAuth.username || builtins.isNull cfg.config.basicAuth.passwordFile then

```suggestion
              (if (cfg.config.basicAuth.username == null || cfg.config.basicAuth.passwordFile == null) then
```
explizit comparisons are easier to read
