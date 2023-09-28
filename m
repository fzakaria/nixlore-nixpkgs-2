From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs-replicate: bump version 3.1.0
Date: Thu, 28 Sep 2023 21:11:31 +0000
Message-ID: <250845.rc1340672865@nixpkgs.nixlore.dev>
In-Reply-To: <250845.patch.b3730275397c@nixpkgs.nixlore.dev>
References: <250845@nixpkgs.nixlore.dev> <250845.patch.b3730275397c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250845#discussion_r1340672865
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfs-replicate/default.nix b/pkgs/tools/backup/zfs-replicate/default.nix
> @@ -1,22 +1,29 @@
> [...]
> +    hash = "sha256-mRINo20/uFlWtP5W7w+D2E9o89hlAsqZmBjuv0qWP9k=";
>    };
>  
>    postPatch = ''
> -    sed -i setup.cfg \
> -      -e '/--cov.*/d'
> +    sed -i pyproject.toml -e '/--cov[^"]*/d'
>    '';

```suggestion

  nativeBuildInputs = [
    poetry-core
  ];

```

Maybe `poetry` is needed
