From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] electron: build from source
Date: Thu, 14 Sep 2023 00:32:38 +0000
Message-ID: <254423.rc1325205705@nixpkgs.nixlore.dev>
In-Reply-To: <254423.patch.b74412f7419d@nixpkgs.nixlore.dev>
References: <254423@nixpkgs.nixlore.dev> <254423.patch.b74412f7419d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254423#discussion_r1325205705
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/electron/common.nix b/pkgs/development/tools/electron/common.nix
> @@ -0,0 +1,180 @@
> [...]
> +    echo 'checkout_rts_model = false' >> build/config/gclient_args.gni
> +    echo 'checkout_src_internal = false' >> build/config/gclient_args.gni
> +    echo 'cros_boards = ""' >> build/config/gclient_args.gni
> +    echo 'cros_boards_with_qemu_images = ""' >> build/config/gclient_args.gni
> +    echo 'generate_location_tags = true' >> build/config/gclient_args.gni
> +
> +    echo 'LASTCHANGE=${info.deps."src".rev}-refs/heads/master@{#0}'        > build/util/LASTCHANGE
> +    echo '1555555555'                                                      > build/util/LASTCHANGE.committime

Perhaps

```suggestion
    echo "$SOURCE_DATE_EPOCH"                                              > build/util/LASTCHANGE.committime
```
