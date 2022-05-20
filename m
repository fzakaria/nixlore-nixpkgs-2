From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] whoogle-search: create new package
Date: Fri, 20 May 2022 12:03:47 +0000
Message-ID: <167249.rc878073405@nixpkgs.nixlore.dev>
In-Reply-To: <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
References: <167249@nixpkgs.nixlore.dev> <167249.patch.1a6070c96849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167249#discussion_r878073405
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/whoogle-search/default.nix b/pkgs/applications/networking/whoogle-search/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    ln -s /var/lib/whoogle-search/static $out/${python3.sitePackages}/app/static
> +  '';
> +
> +  postPatch = ''
> +    # Remove the version pinning
> +    sed -i 's/[><=]=[0-9.]*//' requirements.txt
> +
> +    # Remove dev packages and packages installed by dependencies

```suggestion
    # Remove dev packages
```
We shouldn't remove them. If any dependency no longer relies on them whoogle will break.
