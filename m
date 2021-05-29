From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpra: Add NVENC support
Date: Sat, 29 May 2021 00:11:39 +0000
Message-ID: <124335.rc641861419@nixpkgs.nixlore.dev>
In-Reply-To: <124335.patch.80e86f8871e3@nixpkgs.nixlore.dev>
References: <124335@nixpkgs.nixlore.dev> <124335.patch.80e86f8871e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124335#discussion_r641861419
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -111,8 +120,7 @@ in buildPythonApplication rec {
>        --set XPRA_XKB_CONFIG_ROOT "${xorg.xkeyboardconfig}/share/X11/xkb"
>        --prefix LD_LIBRARY_PATH : ${libfakeXinerama}/lib
>        --prefix PATH : ${lib.makeBinPath [ getopt xorgserver xauth which util-linux pulseaudio ]}
> -    )
> -  '';
> +  '' + lib.optionalString withNvenc "--prefix LD_LIBRARY_PATH : ${nvidia_x11}/lib" + ")";

```suggestion
  '' + lib.optionalString withNvenc ''
      --prefix LD_LIBRARY_PATH : ${nvidia_x11}/lib
  '' + ''
    )
  '';
```
This should make it a non-rebuld
