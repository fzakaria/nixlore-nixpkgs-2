From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Improved submodule `name` passing
Date: Wed, 05 May 2021 09:09:32 +0000
Message-ID: <97378.c832536902@nixpkgs.nixlore.dev>
In-Reply-To: <97378@nixpkgs.nixlore.dev>
References: <97378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97378#issuecomment-832536902
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```nix
> { names, ... }: {
>   result = names.myName;
> }
> ```
This is an improvement, but I don't think it's necessary.
We can use the lexical scope:
```nix
{ name, ... }:
let virtualHostName = name;
in {
  options.locations = mkOption {
    type = submodule ({ name }:
      let locationName = name;
      in {
        config.baseUrl = lib.mkDefault "${virtualHostName}/${locationName}";
      });
  };
}
```
Granted, this does not work for directly nested `attrsOf (attrsOf submodule)` but that's a code smell anyway, because the relation between these layers is unclear and you can't really extend the outer attrset with other options. (`webserver.hosts.<name>.locations.<name>.xyz` vs `webserver.hosts.<name>.<name>.xyz`)
