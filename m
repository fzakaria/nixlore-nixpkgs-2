From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages.system76, system76-acpi, system76-io: init at 1.0.x
Date: Fri, 28 Aug 2020 13:26:28 +0000
Message-ID: <96514.rc479287620@nixpkgs.nixlore.dev>
In-Reply-To: <96514@nixpkgs.nixlore.dev>
References: <96514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96514#discussion_r479287620
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/system76-acpi-dkms/default.nix b/pkgs/os-specific/linux/system76-acpi-dkms/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  buildFlags = [
> +    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +  ];
> +
> +  outputs = [ "out" ];
> +  installPhase = ''
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/misc
> +    cp system76_acpi.ko $out/lib/modules/${kernel.modDirVersion}/misc

```suggestion
    install -D system76_acpi.ko $out/lib/modules/${kernel.modDirVersion}/misc/system76_acpi.ko
```
