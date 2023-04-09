From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] promscale: 0.10.0 -> 0.17.0
Date: Sun, 09 Apr 2023 02:04:46 +0000
Message-ID: <220812.rc1161180631@nixpkgs.nixlore.dev>
In-Reply-To: <220812.patch.0e191c7ec12e@nixpkgs.nixlore.dev>
References: <220812@nixpkgs.nixlore.dev> <220812.patch.0e191c7ec12e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220812#discussion_r1161180631
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/promscale_extension.nix b/pkgs/servers/sql/postgresql/ext/promscale_extension.nix
> @@ -0,0 +1,60 @@
> [...]
> +      hash = "sha256-bXwvOv6T09EsCu+QCOCZny+V/Cy1UvCP6zlE8TdBlEg=";
> +    })
> +  ];
> +
> +  preBuild = ''
> +    patchShebangs create-upgrade-symlinks.sh
> +    patchShebangs extract-extension-version.sh
> +    ## A hack to boostrap the build, some pgx commands require this file. It gets re-generated later.

```suggestion
    # Hack to boostrap the build because some pgx commands require this file. It gets re-generated later.
```
