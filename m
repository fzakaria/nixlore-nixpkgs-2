From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prosody: support mod_http_file_share
Date: Sun, 15 Jan 2023 01:48:05 +0000
Message-ID: <171855.rc1070475783@nixpkgs.nixlore.dev>
In-Reply-To: <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
References: <171855@nixpkgs.nixlore.dev> <171855.patch.d4954e0df299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171855#discussion_r1070475783
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -418,15 +427,28 @@ let
> [...]
>    };
>  
> +  httpFileShareOpts = { ... }: {
> +    freeformType = with types;
> +      let atom = oneOf [ int bool str (listOf atom) ]; in
> +      attrsOf (nullOr atom) // {
> +        description = "int, bool, string or list of them";
> +      };

```suggestion
    freeformType = with types; attrsOf (nullOr (oneOf [ int bool str (listOf atom))) // {
        description = "int, bool, string or list of them";
      };
```
