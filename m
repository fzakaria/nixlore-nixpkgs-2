From: "nothingmuch" <nothingmuch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] librem-ec-acpi: init at 0.9.1
Date: Sat, 07 Aug 2021 23:28:28 +0000
Message-ID: <132706.rc684689451@nixpkgs.nixlore.dev>
In-Reply-To: <132706.patch.015095ebc203@nixpkgs.nixlore.dev>
References: <132706@nixpkgs.nixlore.dev> <132706.patch.015095ebc203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132706#discussion_r684689451
X-GitHub-Login: nothingmuch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/librem-ec-acpi/default.nix b/pkgs/os-specific/linux/librem-ec-acpi/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  installPhase = ''
> +    install -D librem_ec_acpi.ko $out/lib/modules/${kernel.modDirVersion}/misc/librem_ec_acpi.ko
> +  '';
> +
> +  meta = with lib; {
> +    license = [ licenses.gpl2Only ];
> +    platforms = [ "i686-linux" "x86_64-linux" ];
> +    broken = versionOlder kernel.version "5.13";

I only tested with 5.13, but the PureOS 10 beta live usb uses a 5.10 kernel (but doesn't load the module, and i didn't install it to try), so this might be too pessimistic
