From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysdig: fix bash-completion location
Date: Thu, 03 Dec 2020 13:10:22 +0000
Message-ID: <105684.rc535213502@nixpkgs.nixlore.dev>
In-Reply-To: <105684.rc535004916@nixpkgs.nixlore.dev>
References: <105684@nixpkgs.nixlore.dev> <105684.rc535004916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105684#discussion_r535213502
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/sysdig/default.nix b/pkgs/os-specific/linux/sysdig/default.nix
> @@ -38,19 +38,28 @@ stdenv.mkDerivation rec {
> [...]
> +    ''
> +    + optionalString (kernel != null) ''
> +      make install_driver
> +      kernel_dev=${kernel.dev}
> +      kernel_dev=''${kernel_dev#/nix/store/}
> +      kernel_dev=''${kernel_dev%%-linux*dev*}
> +      if test -f "$out/lib/modules/${kernel.modDirVersion}/extra/sysdig-probe.ko"; then
> +          sed -i "s#$kernel_dev#................................#g" $out/lib/modules/${kernel.modDirVersion}/extra/sysdig-probe.ko

Same as https://github.com/NixOS/nixpkgs/pull/105684#discussion_r535213327
