From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Implement a packages option for tmpfiles
Date: Wed, 15 Jul 2020 07:03:28 +0000
Message-ID: <93073.rc454835762@nixpkgs.nixlore.dev>
In-Reply-To: <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
References: <93073@nixpkgs.nixlore.dev> <93073.patch.a44b2cdd3a85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93073#discussion_r454835762
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -1030,6 +1040,36 @@ in
> [...]
> +        ln -s "${systemd}/example/tmpfiles.d/systemd.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nologin.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-nspawn.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/systemd-tmp.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/tmp.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/var.conf"
> +        ln -s "${systemd}/example/tmpfiles.d/x11.conf"
> +      '')

```suggestion
        for f in ${systemd}/example/tmpfiles.d/*.conf; do
          ln -s $f
        done
      '')
```
