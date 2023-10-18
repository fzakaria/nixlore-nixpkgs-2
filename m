From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Wed, 18 Oct 2023 20:17:36 +0000
Message-ID: <257733.rc1364486618@nixpkgs.nixlore.dev>
In-Reply-To: <257733.rc1360580987@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.rc1360580987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1364486618
X-GitHub-Login: RatCornu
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

I added a comment and change the function name to `toHOCON`
