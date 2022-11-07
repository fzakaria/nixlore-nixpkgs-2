From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Mon, 07 Nov 2022 22:15:49 +0000
Message-ID: <196556.rc1015952473@nixpkgs.nixlore.dev>
In-Reply-To: <196556.rc1002223594@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.rc1002223594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1015952473
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +    sed -i 's#RMMOD=/sbin/rmmod#LSMOD=${kmod}/bin/rmmod#' script/ethercatctl.in
> +    sed -i 's#MODINFO=/sbin/modinfo#LSMOD=${kmod}/bin/modinfo#' script/ethercatctl.in
> +    sed -i 's#IP=/bin/ip#LSMOD=${iproute2}/bin/ip#' script/ethercatctl.in
> +  '';
> +
> +  configurePhase = ''
> +    bash ./bootstrap
> +    ./configure --prefix=$out --with-linux-dir="${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/" --disable-8139too --disable-e100 --disable-e1000 --disable-e1000e --disable-r8169 --disable-igb --enable-ccat

``--prefix`` should be added automtically. https://github.com/NixOS/nixpkgs/blob/db76c8377c352e25ee27846c06039ac9f7a0f341/pkgs/stdenv/generic/setup.sh#L1052


Also I am getting a hash mismatch for src and now the patch no longer applies.

and to fix the problem: The quoting is off. When using ``  "--with-linux-dir=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build/"`` it works which should be fine since the path practically cannot contain a space.
