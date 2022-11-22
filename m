From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkYarnPackage: fix meta
Date: Tue, 22 Nov 2022 22:57:10 +0000
Message-ID: <202328.rc1029894116@nixpkgs.nixlore.dev>
In-Reply-To: <202328.patch.74ad812b931a@nixpkgs.nixlore.dev>
References: <202328@nixpkgs.nixlore.dev> <202328.patch.74ad812b931a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202328#discussion_r1029894116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix b/pkgs/development/tools/yarn2nix-moretea/yarn2nix/default.nix
> @@ -376,11 +376,11 @@ in rec {
> [...]
>        meta = {
>          inherit (nodejs.meta) platforms;
> -        description = packageJSON.description or "";
> -        homepage = packageJSON.homepage or "";
> -        version = packageJSON.version or "";
> -        license = if packageJSON ? license then getLicenseFromSpdxId packageJSON.license else "";
> -      } // (attrs.meta or {});
> +        inherit version;

```suggestion
```
meta.version is deprecated
