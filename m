From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 13:25:49 +0000
Message-ID: <243569.rc1264411894@nixpkgs.nixlore.dev>
In-Reply-To: <243569.patch.8811500a671c@nixpkgs.nixlore.dev>
References: <243569@nixpkgs.nixlore.dev> <243569.patch.8811500a671c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243569#discussion_r1264411894
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trelay/default.nix b/pkgs/os-specific/linux/trelay/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +      but without any MAC address checks.
> +
> +      This makes it possible to bridge client mode or ad-hoc mode wifi devices to ethernet VLANs,
> +      assuming the remote end uses the same source MAC address as the device that packets are
> +      supposed to exit from.
> +    '';
> +    homepage = "https://github.com/openwrt/openwrt/tree/main/package/kernel/trelay";
> +    license = licenses.gpl2;

Looking at [trelay.c](https://github.com/openwrt/openwrt/blob/5ed185bfbd9719ef3b114fa6faeb343ac87b2490/package/kernel/trelay/src/trelay.c), I think it is licensed as
```suggestion
    license = licenses.gpl2Plus;
```
