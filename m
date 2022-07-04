From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] qt4: remove
Date: Mon, 04 Jul 2022 19:32:23 +0000
Message-ID: <174634.rc913240843@nixpkgs.nixlore.dev>
In-Reply-To: <174634@nixpkgs.nixlore.dev>
References: <174634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174634#discussion_r913240843
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/qucs-s/default.nix b/pkgs/applications/science/electronics/qucs-s/default.nix
> @@ -1,28 +1,26 @@
> [...]
>    nativeBuildInputs = [ wrapGAppsHook cmake ];
> -  buildInputs = [ flex bison qt4 libX11 gperf adms ] ++ kernels;
> +  buildInputs = [ flex bison qtbase qttools qtscript libX11 gperf adms ] ++ kernels;
>  
>    preConfigure = ''
>      # Make custom kernels avaible from qucs-s
>      gappsWrapperArgs+=(--prefix PATH ":" ${lib.escapeShellArg (lib.makeBinPath kernels)})
>    '';

```suggestion
  # Make custom kernels avaible from qucs-s
  qtWrapperArgs = [ "--prefix PATH : ${lib.escapeShellArg (lib.makeBinPath kernels)})" ];
```
