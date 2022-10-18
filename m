From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Tue, 18 Oct 2022 18:58:00 +0000
Message-ID: <196556.rc998602929@nixpkgs.nixlore.dev>
In-Reply-To: <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r998602929
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    bash ./bootstrap
> +    ./configure --prefix=$out --with-linux-dir="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/" --disable-8139too --disable-e100 --disable-e1000 --disable-e1000e --disable-r8169 --disable-igb --enable-ccat
> +
> +    # Copy configured build directory, to use with erhetcat-rs (https://github.com/ethercat-rs/ethercat)
> +    mkdir -p $out/build/
> +    cp -r * $out/build/
> +
> +    make all modules

This should use buildFlags/makeFlags
