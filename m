From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] werf: 1.2.168 -> 1.2.173
Date: Sun, 11 Sep 2022 13:54:59 +0000
Message-ID: <189893.rc967832862@nixpkgs.nixlore.dev>
In-Reply-To: <189893.patch.18eba591805e@nixpkgs.nixlore.dev>
References: <189893@nixpkgs.nixlore.dev> <189893.patch.18eba591805e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189893#discussion_r967832862
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/werf/default.nix b/pkgs/applications/networking/cluster/werf/default.nix
> @@ -4,30 +4,32 @@
> [...]
>    subPackages = [ "cmd/werf" ];
>  
>    nativeBuildInputs = [ installShellFiles ];
> -  buildInputs = lib.optionals stdenv.isLinux [ btrfs-progs glibc.static ];
> +
> +  buildInputs = [ ]
> +    ++ lib.optionals stdenv.isLinux [ btrfs-progs ]
> +    ++ lib.optionals (stdenv.hostPlatform.libc == "glibc") [ stdenv.cc.libc.static ];

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isGnu [ stdenv.cc.libc.static ];
```
Would that be equivalent?
