From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: add `extraArgs` and properly escape systemd exec args
Date: Mon, 11 Apr 2022 16:57:54 +0000
Message-ID: <168292.rc847547217@nixpkgs.nixlore.dev>
In-Reply-To: <168292.patch.dccd5a44d1b2@nixpkgs.nixlore.dev>
References: <168292@nixpkgs.nixlore.dev> <168292.patch.dccd5a44d1b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168292#discussion_r847547217
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -9,8 +9,9 @@ let
>    escape    = builtins.replaceStrings ["%"] ["%%"];
>    ifNotNull = v: s: optionalString (v != null) s;
>  
> -  startupCommand = lib.concatStringsSep " "
> -    [ # Basic startup
> +  startupCommand = lib.escapeShellArgs " "

```suggestion
  startupCommand = lib.escapeShellArgs
```
