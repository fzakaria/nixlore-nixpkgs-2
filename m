From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 20:17:44 +0000
Message-ID: <163009.rc822036575@nixpkgs.nixlore.dev>
In-Reply-To: <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev> <163009.patch.252f20aaa274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#discussion_r822036575
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nbd.nix b/nixos/modules/services/networking/nbd.nix
> @@ -0,0 +1,152 @@
> [...]
> +        exportname = path;
> +      }
> +      // extraOptions
> +      // (if (allowAddresses != null)
> +      then {
> +        authfile = pkgs.writeText "authfile" ''
> +          ${concatStringsSep "\n" allowAddresses}
> +        '';

```suggestion
        authfile = pkgs.writeText "authfile" (concatStringsSep "\n" allowAddresses);
```
unless the trailing newline added by the interpolation is vital
