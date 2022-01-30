From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cloud-init: add support for network configuration
Date: Sun, 30 Jan 2022 18:11:47 +0000
Message-ID: <157146.rc795224472@nixpkgs.nixlore.dev>
In-Reply-To: <157146.patch.f01af2e12689@nixpkgs.nixlore.dev>
References: <157146@nixpkgs.nixlore.dev> <157146.patch.f01af2e12689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157146#discussion_r795224472
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -25,6 +28,13 @@ python3.pkgs.buildPythonApplication rec {
>    prePatch = ''
>      substituteInPlace setup.py \
>        --replace /lib/systemd $out/lib/systemd
> +
> +    substituteInPlace cloudinit/net/networkd.py \
> +      --replace "['/usr/sbin', '/bin']" "['/usr/sbin', '/bin', '${iproute2}/bin', '${pkgs.systemd}/bin']"

```suggestion
      --replace "['/usr/sbin', '/bin']" "['/usr/sbin', '/bin', '${iproute2}/bin', '${systemd}/bin']"
```
