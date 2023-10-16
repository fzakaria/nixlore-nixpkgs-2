From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 16 Oct 2023 12:27:59 +0000
Message-ID: <257733.rc1360580987@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1360580987
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,200 @@
> [...]
> +          let
> +            attrType = builtins.typeOf attr;
> +          in if attrType == "string" then ''"${attr}"''
> +            else if attrType == "int" then ''${toString attr}''
> +            else if attrType == "bool" then boolToString attr
> +            else ''${toString attr}''
> +        );
> +        configFile = pkgs.writeText "server.conf" (strings.concatStrings [

Maybe you could add a comment somewhere that this is HOCON? This is probably fine for now, but I suspect that a generator will be added in the future, as more software starts to use this config format. And then, it would be nice to be able to find this service with grep.
