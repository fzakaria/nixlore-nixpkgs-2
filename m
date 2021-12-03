From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: fix conditional, undefined variable
Date: Fri, 03 Dec 2021 16:00:33 +0000
Message-ID: <132688.rc762057658@nixpkgs.nixlore.dev>
In-Reply-To: <132688.patch.b4863190f277@nixpkgs.nixlore.dev>
References: <132688@nixpkgs.nixlore.dev> <132688.patch.b4863190f277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132688#discussion_r762057658
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -241,7 +242,7 @@ def main() -> None:
>              if os.readlink(system_dir(*gen)) == args.default_config:
>                  write_loader_conf(*gen)
>          except OSError as e:
> -            print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
> +            print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(gen[0] if gen[0] else "system", e), file=sys.stderr)


```suggestion
            profile = gen[0] or "system"
            print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)
```
