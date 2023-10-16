From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tachidesk-server: init at 0.7.0
Date: Mon, 16 Oct 2023 13:30:00 +0000
Message-ID: <257733.rc1360670367@nixpkgs.nixlore.dev>
In-Reply-To: <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
References: <257733@nixpkgs.nixlore.dev> <257733.patch.2920ae5b5baf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257733#discussion_r1360670367
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/tachidesk-server.nix b/nixos/modules/services/web-apps/tachidesk-server.nix
> @@ -0,0 +1,200 @@
> [...]
> +        boolToString = b: if b then ''true'' else ''false'';
> +        mapAttrToString = attr: (
> +          let
> +            attrType = builtins.typeOf attr;
> +          in if attrType == "string" then ''"${attr}"''
> +            else if attrType == "int" then ''${toString attr}''
> +            else if attrType == "bool" then boolToString attr
> +            else ''${toString attr}''

Just a bit of shortening and a throw as a precaution

```suggestion
          in if builtins.elem attrType [ "string" "path" "int" "float" ] then ''"${toString attr}"''
            else if attrType == "bool" then boolToString attr
            # attrs, list, lambda, null
            else throw ''
              [tachidesk-server]: invalid config value type '${attrType}'.
            ''
```
