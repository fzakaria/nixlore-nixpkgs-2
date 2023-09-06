From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Listmonk fixing wrong types
Date: Wed, 06 Sep 2023 19:08:30 +0000
Message-ID: <253000.rc1317712804@nixpkgs.nixlore.dev>
In-Reply-To: <253000.patch.f3841aa99b01@nixpkgs.nixlore.dev>
References: <253000@nixpkgs.nixlore.dev> <253000.patch.f3841aa99b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253000#discussion_r1317712804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/listmonk.nix b/nixos/modules/services/mail/listmonk.nix
> @@ -54,7 +54,7 @@ let
>  
>        smtp = mkOption {
>          type = listOf (submodule {
> -          freeformType = with types; attrsOf (oneOf [ str int bool ]);
> +          freeformType = with types; attrs;

```suggestion
          freeformType = with types; attrsOf anything;
```
Maybe this allows more flexibility while still retaining some types.
