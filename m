From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Tue, 18 Oct 2022 18:58:09 +0000
Message-ID: <196556.rc998603050@nixpkgs.nixlore.dev>
In-Reply-To: <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r998603050
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    mkdir -p $out/etc/udev/rules.d/
> +    echo KERNEL=\"EtherCAT[0-9]*\", MODE=\"0664\" > $out/etc/udev/rules.d/99-EtherCAT.rules
> +
> +    mv $out/etc/ $out/templates/
> +
> +    mkdir -p $out/lib/modules/${kernel.modDirVersion}/misc/
> +    cp devices/ec_generic.ko $out/lib/modules/${kernel.modDirVersion}/misc/
> +    cp master/ec_master.ko $out/lib/modules/${kernel.modDirVersion}/misc/

This should be done in postInstall
