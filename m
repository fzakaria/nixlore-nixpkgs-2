From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:40:12 +0000
Message-ID: <174634.rc913243085@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913243085
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
> @@ -1,28 +1,26 @@
> [...]
>      rev = version;
> -    sha256 = "0rrq2ddridc09m6fixdmbngn42xmv8cmdf6r8zzn2s98fqib5qd6";
> +    hash = "sha256-EvRL3L/vD+H/rRuwhzAm+EvH4vsn42J9js/3p+vmeP0=";
>    };
>  
>    nativeBuildInputs = [ wrapGAppsHook cmake ];
> -  buildInputs = [ flex bison qt4 libX11 gperf adms ] ++ kernels;
> +  buildInputs = [ flex bison qtbase qttools qtscript libX11 gperf adms ] ++ kernels;

```suggestion
```
1. `flex bison libX11 gperf adms` are not actually needed
2. `qttools` should be moved to `nativeBuildInputs`
3. `qtscript` is not needed ([qucs-s >= 0.0.24](https://github.com/ra3xdh/qucs_s/releases/tag/0.0.24))
4. kernels are not needed for build, only for runtime
