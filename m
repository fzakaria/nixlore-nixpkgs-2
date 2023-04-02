From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dae: init at 0.1.5
Date: Sun, 02 Apr 2023 10:47:21 +0000
Message-ID: <223389.rc1155286373@nixpkgs.nixlore.dev>
In-Reply-To: <223389.patch.405977f9064a@nixpkgs.nixlore.dev>
References: <223389@nixpkgs.nixlore.dev> <223389.patch.405977f9064a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223389#discussion_r1155286373
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dae/default.nix b/pkgs/tools/networking/dae/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    "-X github.com/daeuniverse/dae/cmd.Version=${version}"
> +    "-X github.com/daeuniverse/dae/common/consts.MaxMatchSetLen_=64"
> +  ];
> +
> +  preBuild = ''
> +    unset STRIP
> +    make CFLAGS="-D__REMOVE_BPF_PRINTK -fno-stack-protector" \
> +    CLANG=${lib.getExe llvmPackages_15.clang} \

```suggestion
    CLANG=${lib.getExe buildPackages.clang} \
```
(If the default version of clang works)
