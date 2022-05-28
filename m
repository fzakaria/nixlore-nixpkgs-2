From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Sat, 28 May 2022 11:03:02 +0000
Message-ID: <172849.rc884120202@nixpkgs.nixlore.dev>
In-Reply-To: <172849.patch.a30de3b849bb@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev> <172849.patch.a30de3b849bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#discussion_r884120202
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py
> @@ -244,27 +258,29 @@ def main() -> None:
> [...]
> +        if installed_match is None:
> +            raise Exception("could not find any previously installed systemd-boot")
> +
> +        if available_match is None:
> +            raise Exception("could not determine systemd-boot version")
>  
> -        if needs_install:
> +        installed_version = installed_match.group(2)

```suggestion
        installed_version = installed_match.group(1)
```
