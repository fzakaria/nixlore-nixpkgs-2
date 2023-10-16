From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 16 Oct 2023 13:17:02 +0000
Message-ID: <257733.rc1360652934@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1360652934
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,200 @@
> [...]
> +            else if attrType == "int" then ''${toString attr}''
> +            else if attrType == "bool" then boolToString attr
> +            else ''${toString attr}''
> +        );
> +        configFile = pkgs.writeText "server.conf" (strings.concatStrings [
> +          ''
> +            server.ip = "${cfg.config.ip}"
> +            server.port = ${toString cfg.config.port}

While it's a bit confusing, the upstream config seems to wrap this in quotes

```suggestion
            server.port = "${toString cfg.config.port}"
```
