From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: add Dynamic Boost support
Date: Wed, 18 Jan 2023 01:00:25 +0000
Message-ID: <211300.rc1072983192@nixpkgs.nixlore.dev>
In-Reply-To: <211300.patch.8b493e8cfe3a@nixpkgs.nixlore.dev>
References: <211300@nixpkgs.nixlore.dev> <211300.patch.8b493e8cfe3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211300#discussion_r1072983192
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/builder.sh b/pkgs/os-specific/linux/nvidia-x11/builder.sh
> @@ -190,9 +190,13 @@ installPhase() {
>          mkdir -p $bin/share/man/man1
>          cp -p *.1.gz $bin/share/man/man1
>          rm -f $bin/share/man/man1/{nvidia-xconfig,nvidia-settings,nvidia-persistenced}.1.gz
> +        if [ -e "nvidia-dbus.conf" ]; then
> +            mkdir -p $bin/share/dbus-1/system.d
> +            cp nvidia-dbus.conf $bin/share/dbus-1/system.d

```suggestion
            install -Dm644 nvidia-dbus.conf $bin/share/dbus-1/system.d/nvidia-dbus.conf
```
