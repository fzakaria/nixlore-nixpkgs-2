From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkd-notify: init at unstable-2022-11-29
Date: Mon, 15 May 2023 10:31:45 +0000
Message-ID: <229222.rc1193646755@nixpkgs.nixlore.dev>
In-Reply-To: <229222.patch.62d4e490d4c2@nixpkgs.nixlore.dev>
References: <229222@nixpkgs.nixlore.dev> <229222.patch.62d4e490d4c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229222#discussion_r1193646755
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/networkd-notify/default.nix b/pkgs/tools/networking/networkd-notify/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    install -D -m0644 networkd-notify.desktop -t "$out/share/applications/"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Desktop notification integration for systemd-networkd";
> +    homepage = "https://gitlab.com/wavexx/networkd-notify";
> +    maintainers = with maintainers; [ danc86 ];
> +    license = licenses.gpl3;

```suggestion
    license = licenses.gpl3;
    platforms = platforms.linux;
```

```
nix-repl> lib.platforms.linux
[ "aarch64-linux" "armv5tel-linux" "armv6l-linux" "armv7a-linux" "armv7l-linux" "i686-linux" "loongarch64-linux" "m68k-linux" "microblaze-linux" "microblazeel-linux" "mipsel-linux" "mips64el-linux" "powerpc64-linux" "powerpc64le-linux" "riscv32-linux" "riscv64-linux" "s390-linux" "s390x-linux" "x86_64-linux" ]
