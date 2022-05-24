From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Tue, 24 May 2022 10:24:29 +0000
Message-ID: <172849.rc880333029@nixpkgs.nixlore.dev>
In-Reply-To: <172849.rc880323429@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev> <172849.rc880323429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#discussion_r880333029
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -244,27 +258,29 @@ def main() -> None:
> [...]
> -            if systemd_version != sdboot_version:
> -                print("updating systemd-boot from %s to %s" % (sdboot_version, systemd_version))
> -                needs_install = True
> +        if sdboot_version_match is None:
> +            raise Exception("could not find any previously installed systemd-boot")
> +
> +        if systemd_version_match is None:
> +            raise Exception("could not determine systemd-boot version")

I don't see why, per

> https://docs.python.org/3/library/re.html#re.search

`re.search` may return `None`, and `systemd_version_match` is

```
systemd_version_match = re.search("^\((.*)\)$", systemd)
```
