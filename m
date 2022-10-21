From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Fri, 21 Oct 2022 06:23:59 +0000
Message-ID: <196556.rc1001411599@nixpkgs.nixlore.dev>
In-Reply-To: <196556.rc998602929@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.rc998602929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1001411599
X-GitHub-Login: simonkampe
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

I put the `all modules` in makeFlags instead, and moved the mkdir/cp to configurePhase.
