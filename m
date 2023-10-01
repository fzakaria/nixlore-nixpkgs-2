From: "i-am-logger" <i-am-logger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] qhyccd_sdk: init at 23.09.06
Date: Sun, 01 Oct 2023 21:24:06 +0000
Message-ID: <254714.rc1342190022@nixpkgs.nixlore.dev>
In-Reply-To: <254714.rc1324283952@nixpkgs.nixlore.dev>
References: <254714@nixpkgs.nixlore.dev> <254714.rc1324283952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254714#discussion_r1342190022
X-GitHub-Login: i-am-logger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qh/qhyccd_sdk/package.nix b/pkgs/by-name/qh/qhyccd_sdk/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +
> +    mkdir -p $out/sbin
> +
> +    substituteInPlace ./install.sh ./distclean.sh ./uninstall.sh \
> +      --replace /lib/udev $out/lib/udev \
> +      --replace /etc/udev $out/etc/udev \
> +      --replace "cp -a sbin/fxload" "# cp -a /sbin/fxload" \
> +      --replace /usr/local $out/usr/local \

the sdk's `install.sh` scripts does this

```mkdir -p /usr/local/cmake_modules
cp -a usr/local/cmake_modules/*  /usr/local/cmake_modules

mkdir -p /usr/local/doc
cp -a usr/local/doc/*  /usr/local/doc

mkdir -p /usr/local/fx3load
cp -a usr/local/fx3load/*  /usr/local/fx3load

mkdir -p /usr/local/lib
cp -a usr/local/lib/*  /usr/local/lib

mkdir -p /usr/local/include
cp -a usr/local/include/*  /usr/local/include
```
as well as some directories in `/usr/share`

I can generalize the two lines
```
      --replace /usr/local $out/usr/local \
      --replace /usr/share/usb $out/usr/share/usb \
```

to one:
```
      --replace /usr $out/usr \
```
i'll do that later tonight
