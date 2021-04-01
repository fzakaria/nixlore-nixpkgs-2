From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitflowers: init at 2.0
Date: Thu, 01 Apr 2021 22:53:15 +0000
Message-ID: <117846.rc605987916@nixpkgs.nixlore.dev>
In-Reply-To: <117846.patch.f6ecdb77cb5d@nixpkgs.nixlore.dev>
References: <117846@nixpkgs.nixlore.dev> <117846.patch.f6ecdb77cb5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117846#discussion_r605987916
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitflowers/default.nix b/pkgs/applications/blockchains/bitflowers/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    boost
> +  ];
> +
> +  buildPhase = ''
> +    patchShebangs share/genbuild.sh
> +    make clean
> +    make
> +  '';

```suggestion
  preBuild = ''
    patchShebangs share/genbuild.sh
    make clean
  '';
```
