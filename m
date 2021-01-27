From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amazon-ec2-utils: Merge with / replace ec2-utils
Date: Wed, 27 Jan 2021 14:01:18 +0000
Message-ID: <110930.rc565330285@nixpkgs.nixlore.dev>
In-Reply-To: <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
References: <110930@nixpkgs.nixlore.dev> <110930.patch.f39ef5d5d084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110930#discussion_r565330285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/amazon-ec2-utils/default.nix b/pkgs/tools/virtualization/amazon-ec2-utils/default.nix
> @@ -0,0 +1,84 @@
> [...]
> +    chmod +x $out/lib/udev/*
> +
> +    mkdir -p $out/etc/udev/rules.d/
> +
> +    install -m644 51-ec2-hvm-devices.rules $out/etc/udev/rules.d/
> +    install -m645 52-ec2-vcpu.rules $out/etc/udev/rules.d/
> +    install -m644 60-cdrom_id.rules $out/etc/udev/rules.d/
> +    install -m644 70-ec2-nvme-devices.rules $out/etc/udev/rules.d/

```suggestion
    install -Dm644 51-ec2-hvm-devices.rules $out/etc/udev/rules.d/
    install -Dm645 52-ec2-vcpu.rules $out/etc/udev/rules.d/
    install -Dm644 60-cdrom_id.rules $out/etc/udev/rules.d/
    install -Dm644 70-ec2-nvme-devices.rules $out/etc/udev/rules.d/
```
