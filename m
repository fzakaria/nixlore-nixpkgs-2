From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide/php-packages: Drop pkgs from arguments to packages
Date: Sat, 27 Feb 2021 11:15:23 +0000
Message-ID: <114551.rc584108195@nixpkgs.nixlore.dev>
In-Reply-To: <114551.patch.5ad7fb28f6a8@nixpkgs.nixlore.dev>
References: <114551@nixpkgs.nixlore.dev> <114551.patch.5ad7fb28f6a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114551#discussion_r584108195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/couchbase/default.nix b/pkgs/development/php-packages/couchbase/default.nix
> @@ -16,20 +16,20 @@ buildPecl {
>    configureFlags = [ "--with-couchbase" ];
>    broken = lib.versionAtLeast php.version "8.0";
>  
> -  buildInputs = with pkgs; [ libcouchbase zlib ];
> +  buildInputs = [ libcouchbase zlib ];
>    internalDeps = [] ++ lib.optionals (lib.versionOlder php.version "8.0") [ php.extensions.json ];

```suggestion
  internalDeps = lib.optionals (lib.versionOlder php.version "8.0") [ php.extensions.json ];
```
