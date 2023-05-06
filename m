From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: allow arbitrary parameters in upstream servers
Date: Sat, 06 May 2023 17:30:26 +0000
Message-ID: <224688.rc1186724994@nixpkgs.nixlore.dev>
In-Reply-To: <224688.rc1186719985@nixpkgs.nixlore.dev>
References: <224688@nixpkgs.nixlore.dev> <224688.rc1186719985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224688#discussion_r1186724994
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -923,13 +923,11 @@ in
> [...]
>                  options = {
> -                  backup = mkOption {
> -                    type = types.bool;
> -                    default = false;
> -                    description = lib.mdDoc ''
> -                      Marks the server as a backup server. It will be passed
> -                      requests when the primary servers are unavailable.
> -                    '';

Returned `backup` option.
Error with use `freeformType = with types; attrOf (oneOf [ bool int str ]);`:
```
       error: undefined variable 'attrOf'

       at /nix/store/qx77h4vzv2j8lp9s1mvm1xlda8cq45zh-nixos/modules/services/web-servers/nginx/default.nix:925:44:

          924|               type = types.attrsOf (types.submodule {
          925|                 freeformType = with types; attrOf (oneOf [ bool int str ]);
             |                                            ^
          926|                 options = {

```
