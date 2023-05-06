From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] insync: 3.3.5.40925 -> 3.8.5.50499
Date: Sat, 06 May 2023 14:31:44 +0000
Message-ID: <205954.rc1186705301@nixpkgs.nixlore.dev>
In-Reply-To: <205954.patch.7a6a78c9700c@nixpkgs.nixlore.dev>
References: <205954@nixpkgs.nixlore.dev> <205954.patch.7a6a78c9700c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205954#discussion_r1186705301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/insync/v3.nix b/pkgs/applications/networking/insync/v3.nix
> @@ -1,73 +1,115 @@
> [...]
> -    rm $out/lib/insync/libGLX.so.0
> -    rm $out/lib/insync/libQt5*
> -    sed -i 's|/usr/lib/insync|/lib/insync|' "$out/bin/insync"
> -    wrapQtApp "$out/lib/insync/insync"
> +    ln -s ${python37}/lib/libpython3.7m.so $out/lib/insync/libpython3.7m.so.1.0
> +    ln -s ${python37Packages.shiboken2}/lib/python3.7/site-packages/shiboken2 $out/lib/insync/shiboken2
> +    mkdir $out/lib/insync/PySide2/
> +    ln -s ${python37Packages.pyside2}/lib/python3.7/site-packages/PySide2/* $out/lib/insync/PySide2/

```suggestion
    ln -s ${python37Packages.pyside2}/${python37.sitePakcages}/PySide2/* $out/lib/insync/PySide2/
```
