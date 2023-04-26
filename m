From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fusesoc: init at 1.12.0
Date: Wed, 26 Apr 2023 23:07:22 +0000
Message-ID: <215001.rc1178477249@nixpkgs.nixlore.dev>
In-Reply-To: <215001.patch.286e27c139ac@nixpkgs.nixlore.dev>
References: <215001@nixpkgs.nixlore.dev> <215001.patch.286e27c139ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215001#discussion_r1178477249
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simplesat/default.nix b/pkgs/development/python-modules/simplesat/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    version = '0.8.2'
> +    full_version = '0.8.2'
> +    git_revision = '4ce881644c872e629358e31f37bc8d099ce42591'
> +    is_released = True
> +
> +    msi_version = '0.8.2.843'
> +
> +    version_info = (0, 8, 2, 'final', 0)

```suggestion
    version = '${version}'
    full_version = '${version}'
    git_revision = '0000000000000000000000000000000000000000'
    is_released = True

    msi_version = '${version}.000'

    version_info = (${lib.versions.major version}, ${lib.versions.minor version}, ${lib.versions.patch version}, 'final', 0)
```

I don't think we really use the msi version
