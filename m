From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot: Patch for firmwares that fail to load large files
Date: Tue, 30 May 2023 23:00:34 +0000
Message-ID: <235082.rc1210910660@nixpkgs.nixlore.dev>
In-Reply-To: <235082.patch.6727bab05eb5@nixpkgs.nixlore.dev>
References: <235082@nixpkgs.nixlore.dev> <235082.patch.6727bab05eb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235082#discussion_r1210910660
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-boot.nix b/nixos/tests/systemd-boot.nix
> @@ -251,4 +251,29 @@ in
> [...]
> +        # for. Files greater than 10MiB will fail to be read in a
> +        # single Read() call, so systemd-boot will fail to load the
> +        # initrd without a workaround. The number 10MiB was chosen
> +        # because if it were smaller than the kernel size, even the
> +        # LoadImage call would fail, which is not the failure mode
> +        # we're testing for. It needs to be between the kernel size
> +        # and the initrd size.
> +        patches = old.patches or [] ++ [./systemd-boot-ovmf-broken-fat-driver.patch];

```suggestion
        patches = old.patches or [] ++ [ ./systemd-boot-ovmf-broken-fat-driver.patch ];
```
