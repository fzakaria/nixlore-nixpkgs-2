From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 01 Jan 2024 20:20:25 +0000
Message-ID: <257733.rc1439080305@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1439080305
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,227 @@
> [...]
> +        description = "A free and open source manga reader server that runs extensions built for Tachiyomi.";
> +
> +        wantedBy = [ "multi-user.target" ];
> +        wants = [ "network-online.target" ];
> +        after = [ "network-online.target" ];
> +
> +        environment = {
> +          TACHIDESK_SERVER_BASIC_AUTH_PASSWORD = if cfg.config.basicAuth.enable then "${lib.fileContents cfg.config.basicAuth.passwordFile}" else "";

```suggestion
          TACHIDESK_SERVER_BASIC_AUTH_PASSWORD = lib.optionalString (!cfg.config.basicAuth.enable) "${lib.fileContents cfg.config.basicAuth.passwordFile}";
```
we have a shorthand for that
