From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpra: Also add module paths to xorg-uinput.conf
Date: Mon, 10 Oct 2022 23:00:37 +0000
Message-ID: <190862.rc991690076@nixpkgs.nixlore.dev>
In-Reply-To: <190862.rc991688943@nixpkgs.nixlore.dev>
References: <190862@nixpkgs.nixlore.dev> <190862.rc991688943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190862#discussion_r991690076
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/xpra/default.nix b/pkgs/tools/X11/xpra/default.nix
> @@ -189,6 +189,7 @@ in buildPythonApplication rec {
>    # append module paths to xorg.conf
>    postInstall = ''
>      cat ${xorgModulePaths} >> $out/etc/xpra/xorg.conf
> +    cat ${xorgModulePaths} >> $out/etc/xpra/xorg-uinput.conf

Those two files contain different configurations (for non-uinput and uinput). We are just appending `xorgModulePaths` to the existing contents.
