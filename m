From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/maddy: Add tls option
Date: Mon, 01 May 2023 16:55:25 +0000
Message-ID: <227401.rc1181717801@nixpkgs.nixlore.dev>
In-Reply-To: <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
References: <227401@nixpkgs.nixlore.dev> <227401.patch.616ba4ae5cad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227401#discussion_r1181717801
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/maddy.nix b/nixos/modules/services/mail/maddy.nix
> @@ -215,6 +214,65 @@ in {
> [...]
> +            loaders". Currently only the file loader is supported which reads
> +            certificates from files specifying the options `keyPaths` and
> +            `certPaths`.
> +          '';
> +        };
> +
> +        certificates = mkOption {
> +          type = with types; nullOr (listOf (submodule {

Why `null` instead of an empty list? I think an empty list is the better choice for "no certificates", I'd see `null` as a "certificates not applicable", but that's handled via `tls = null;`.

```suggestion
          type = with types; (listOf (submodule {
```
