From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hydra: gc-check-reachability no longer exists in nix 2.4
Date: Mon, 29 Mar 2021 08:06:50 +0000
Message-ID: <117925.rc603089006@nixpkgs.nixlore.dev>
In-Reply-To: <117925.patch.4fa6cfaee975@nixpkgs.nixlore.dev>
References: <117925@nixpkgs.nixlore.dev> <117925.patch.4fa6cfaee975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117925#discussion_r603089006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -280,9 +280,12 @@ in
> [...]
> -      gc-check-reachability = false
> +
> +      ${optionalString (versionOlder (getVersion config.nix.package.out) "2.4pre") ''
> +        # The default (`true') slows Nix down a lot since the build farm
> +        # has so many GC roots.
> +        gc-check-reachability = false
> +      ''}
>      '';

```suggestion
    '' + optionalString (versionOlder (getVersion config.nix.package.out) "2.4pre") ''
      # The default (`true') slows Nix down a lot since the build farm
      # has so many GC roots.
      gc-check-reachability = false
    '';
```
avoids the string var nesting.
