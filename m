From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: Also add module paths to xorg-uinput.conf
Date: Mon, 10 Oct 2022 22:57:38 +0000
Message-ID: <190862.rc991688943@nixpkgs.nixlore.dev>
In-Reply-To: <190862.patch.13c2eb0eb334@nixpkgs.nixlore.dev>
References: <190862@nixpkgs.nixlore.dev> <190862.patch.13c2eb0eb334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190862#discussion_r991688943
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -189,6 +189,7 @@ in buildPythonApplication rec {
>    # append module paths to xorg.conf
>    postInstall = ''
>      cat ${xorgModulePaths} >> $out/etc/xpra/xorg.conf
> +    cat ${xorgModulePaths} >> $out/etc/xpra/xorg-uinput.conf

```suggestion
    cat ${xorgModulePaths} >> $out/etc/xpra/xorg.conf
    ln -s $out/etc/xpra/xorg.conf $out/etc/xpra/xorg-uinput.conf
```
