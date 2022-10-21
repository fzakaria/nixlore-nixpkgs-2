From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igh-ethercat: init at 1.5
Date: Fri, 21 Oct 2022 22:29:38 +0000
Message-ID: <196556.rc1002223504@nixpkgs.nixlore.dev>
In-Reply-To: <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
References: <196556@nixpkgs.nixlore.dev> <196556.patch.68f99e2c451f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196556#discussion_r1002223504
X-GitHub-Login: SuperSandro2000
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

```suggestion
    sed -i script/ethercatctl.in \
      -e 's#LSMOD=/sbin/lsmod#LSMOD=${kmod}/bin/lsmod#' \
      -e 's#MODPROBE=/sbin/modprobe#LSMOD=${kmod}/bin/modprobe#' \
      -e 's#RMMOD=/sbin/rmmod#LSMOD=${kmod}/bin/rmmod#' \
      -e 's#MODINFO=/sbin/modinfo#LSMOD=${kmod}/bin/modinfo#' \
      -e 's#IP=/bin/ip#LSMOD=${iproute2}/bin/ip#' 
```
