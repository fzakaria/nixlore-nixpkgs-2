From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kthxbye: init at 0.15
Date: Fri, 09 Sep 2022 22:54:40 +0000
Message-ID: <190496.rc967528694@nixpkgs.nixlore.dev>
In-Reply-To: <190496.patch.bf5ddca465f1@nixpkgs.nixlore.dev>
References: <190496@nixpkgs.nixlore.dev> <190496.patch.bf5ddca465f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190496#discussion_r967528694
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/prometheus/kthxbye.nix b/pkgs/servers/monitoring/prometheus/kthxbye.nix
> @@ -0,0 +1,53 @@
> [...]
> +    go_1_19
> +    glibc
> +    coreutils
> +  ];
> +
> +  buildPhase = ''
> +    make
> +  '';

```suggestion
  buildPhase = ''
    make -j$NIX_BUILD_CORES
  '';
```
Also I am pretty sure that we do not need to use the makefile and I would highly prefer to not use it and use our tooling
```suggestion
```
