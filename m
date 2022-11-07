From: "simonkampe" <simonkampe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Mon, 07 Nov 2022 19:42:55 +0000
Message-ID: <196556.rc1015830274@nixpkgs.nixlore.dev>
In-Reply-To: <196556.rc1002223504@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.rc1002223504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1015830274
X-GitHub-Login: simonkampe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/igh-ethercat-master/default.nix b/pkgs/os-specific/linux/igh-ethercat-master/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  postPatch = ''
> +    # Patch paths in ethercatctl script template
> +    sed -i 's#LSMOD=/sbin/lsmod#LSMOD=${kmod}/bin/lsmod#' script/ethercatctl.in
> +    sed -i 's#MODPROBE=/sbin/modprobe#LSMOD=${kmod}/bin/modprobe#' script/ethercatctl.in
> +    sed -i 's#RMMOD=/sbin/rmmod#LSMOD=${kmod}/bin/rmmod#' script/ethercatctl.in
> +    sed -i 's#MODINFO=/sbin/modinfo#LSMOD=${kmod}/bin/modinfo#' script/ethercatctl.in
> +    sed -i 's#IP=/bin/ip#LSMOD=${iproute2}/bin/ip#' script/ethercatctl.in

Changed
