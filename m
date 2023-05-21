From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insync: 3.8.5.50499 -> 3.8.6.50504
Date: Sun, 21 May 2023 20:11:11 +0000
Message-ID: <233044.rc1199821141@nixpkgs.nixlore.dev>
In-Reply-To: <233044.patch.00253158de35@nixpkgs.nixlore.dev>
References: <233044@nixpkgs.nixlore.dev> <233044.patch.00253158de35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233044#discussion_r1199821141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/default.nix b/pkgs/applications/networking/insync/default.nix
> @@ -81,30 +82,43 @@ let
> [...]
>      exec "${insync-pkg.outPath}/lib/insync/insync" "$@"
> +    '';
> +
> +    # "insync start" command starts a daemon.
> +    dieWithParent = false;
> +  };
> +
> +in stdenv.mkDerivation {

```suggestion
in stdenvNoCC.mkDerivation {
```
