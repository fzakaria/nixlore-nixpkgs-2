From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Mon, 21 Dec 2020 21:15:50 +0000
Message-ID: <107342.rc546933110@nixpkgs.nixlore.dev>
In-Reply-To: <107342.patch.5bd2aae0d31a@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev> <107342.patch.5bd2aae0d31a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#discussion_r546933110
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/mysql.nix b/nixos/modules/services/databases/mysql.nix
> @@ -16,12 +16,79 @@ let
> [...]
>  
> +  addAttributeName = mapAttrs (a: v: v // {
> +    text = ''
> +      #### MySQL activation script snippet ${a}:
> +      _localstatus=0
> +      ${v.text}
> +      if (( _localstatus > 0 )); then
> +        printf "MySQL activation script snippet '%s' failed (%s)\n" "${a}" "$_localstatus"

```suggestion
        printf "MySQL activation script snippet '%s' failed (%s)\n" ${lib.escapeShellArg a} "$_localstatus"
```
