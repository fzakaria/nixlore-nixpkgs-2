From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gphotos-sync: 2.14.2 -> 3.04
Date: Fri, 17 Jun 2022 00:33:00 +0000
Message-ID: <177358.rc899661827@nixpkgs.nixlore.dev>
In-Reply-To: <177358.patch.29016c67a5e3@nixpkgs.nixlore.dev>
References: <177358@nixpkgs.nixlore.dev> <177358.patch.29016c67a5e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177358#discussion_r899661827
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gphotos-sync/default.nix b/pkgs/tools/backup/gphotos-sync/default.nix
> @@ -1,54 +1,80 @@
> [...]
>  }:
> -
> -python3Packages.buildPythonApplication rec {
> +let
> +  py = python3.override {
> +    packageOverrides = self: super: {
> +      google-auth-oauthlib = super.google-auth-oauthlib.overridePythonAttrs (oldAttrs: rec {
> +        version = "v0.5.2b1";

```suggestion
        version = "0.5.2b1";
```
and update `rev` accordingly.
