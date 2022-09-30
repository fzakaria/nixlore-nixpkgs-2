From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos.fwupd: add remote list option
Date: Fri, 30 Sep 2022 12:37:36 +0000
Message-ID: <193694.rc984547921@nixpkgs.nixlore.dev>
In-Reply-To: <193694.patch.e03e61f62e69@nixpkgs.nixlore.dev>
References: <193694@nixpkgs.nixlore.dev> <193694.patch.e03e61f62e69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193694#discussion_r984547921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fwupd.nix b/nixos/modules/services/hardware/fwupd.nix
> @@ -86,6 +96,15 @@ in {
>          '';
>        };
>  
> +      extraRemotes = mkOption {
> +        type = with types; listOf str;
> +        default = [];
> +        example = literalExpression ''[ "lvfs-testing" ]'';

I believe literals like this can be used literally:

```suggestion
        example = [ "lvfs-testing" ];
```
