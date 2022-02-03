From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/systemd-boot: fix conditional, undefined variable
Date: Thu, 03 Feb 2022 14:10:36 +0000
Message-ID: <132688.rc798600713@nixpkgs.nixlore.dev>
In-Reply-To: <132688.rc762057658@nixpkgs.nixlore.dev>
References: <132688@nixpkgs.nixlore.dev> <132688.rc762057658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132688#discussion_r798600713
X-GitHub-Login: miallo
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

Related to #155054
