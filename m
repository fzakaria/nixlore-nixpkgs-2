From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxConfig: fix build
Date: Thu, 05 Aug 2021 14:58:27 +0000
Message-ID: <132497.rc683535478@nixpkgs.nixlore.dev>
In-Reply-To: <132497.patch.6520949c3ce6@nixpkgs.nixlore.dev>
References: <132497@nixpkgs.nixlore.dev> <132497.patch.6520949c3ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132497#discussion_r683535478
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21452,12 +21452,17 @@ in
> [...]
>      buildPhase = ''
> +      (
>        set -x
>        make \
>          ARCH=${stdenv.hostPlatform.linuxArch} \
>          HOSTCC=${buildPackages.stdenv.cc.targetPrefix}gcc \
>          ${makeTarget}
> +      )

```suggestion
      set -x
      make \
        ARCH=${stdenv.hostPlatform.linuxArch} \
        HOSTCC=${buildPackages.stdenv.cc.targetPrefix}gcc \
        ${makeTarget}
      set +x
```
both works but subshells sometimes have side effects.
