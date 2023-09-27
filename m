From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add per-user groups by default
Date: Wed, 27 Sep 2023 17:09:46 +0000
Message-ID: <199705.rc1338941443@nixpkgs.nixlore.dev>
In-Reply-To: <199705.rc1014715124@nixpkgs.nixlore.dev>
References: <199705@nixpkgs.nixlore.dev> <199705.rc1014715124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199705#discussion_r1338941443
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -117,7 +118,7 @@ let
>        group = mkOption {
>          type = types.str;
>          apply = x: assert (builtins.stringLength x < 32 || abort "Group name '${x}' is longer than 31 characters which is not allowed!"); x;
> -        default = "";
> +        default = name;

@SuperSandro2000: I'm not sure how to do that. Look at the Nix code:

>      group = mkOption {
>        ...
>        default = name;

And
>         (mkIf (config.isNormalUser && lib.versionOlder nixosConfig.system.stateVersion "23.11") {
>          group = mkDefault "users";
>        })

How can I put that in the description? I don't think that's very readable.

Or do you mean something like:

```
if (isNormalUser && versionOlder stateVersion "23.11") then "users" else userName
```
