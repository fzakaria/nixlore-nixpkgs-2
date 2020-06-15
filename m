From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd-boot: update bootloader if needed
Date: Mon, 15 Jun 2020 23:04:42 +0000
Message-ID: <90386.rc440493780@nixpkgs.nixlore.dev>
In-Reply-To: <90386.patch.42b92250b95a@nixpkgs.nixlore.dev>
References: <90386@nixpkgs.nixlore.dev> <90386.patch.42b92250b95a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90386#discussion_r440493780
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -47,9 +47,9 @@ def write_loader_conf(profile, generation):
>          if "@timeout@" != "":
>              f.write("timeout @timeout@\n")
>          if profile:
> -            f.write("default nixos-%s-generation-%d\n" % (profile, generation))
> +            f.write("default nixos-%s-generation-%d.conf\n" % (profile, generation))

```suggestion
            f.write("default nixos-%s-generation-%d.conf\n".format(profile, generation))
```
