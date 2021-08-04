From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-boot-builder.py: ignore profile names with invalid chars
Date: Wed, 04 Aug 2021 17:43:56 +0000
Message-ID: <114637.rc682829619@nixpkgs.nixlore.dev>
In-Reply-To: <114637.patch.e2be5dc1f4f1@nixpkgs.nixlore.dev>
References: <114637@nixpkgs.nixlore.dev> <114637.patch.e2be5dc1f4f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114637#discussion_r682829619
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -222,9 +222,12 @@ def main():
> [...]
> -        if os.readlink(system_dir(*gen)) == args.default_config:
> -            write_loader_conf(*gen)
> +        try:
> +            write_entry(*gen, machine_id)
> +            if os.readlink(system_dir(*gen)) == args.default_config:
> +                write_loader_conf(*gen)
> +        except OSError as e:
> +            print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(profile, e), file=sys.stderr)

I don't think this will ever work, because `profile` is undefined at this point...

This should probably be something like:

```suggestion
            print("ignoring profile '{}' in the list of boot entries because of the following error:\n{}".format(gen[0] if gen[0] else "system", e), file=sys.stderr)
```

Fixed in https://github.com/NixOS/nixpkgs/pull/132688.
