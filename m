From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-2-init: Clean up legacy commands
Date: Sun, 27 Mar 2022 11:09:26 +0000
Message-ID: <165684.rc835890323@nixpkgs.nixlore.dev>
In-Reply-To: <165684.rc835889757@nixpkgs.nixlore.dev>
References: <165684@nixpkgs.nixlore.dev> <165684.rc835889757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165684#discussion_r835890323
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/tmpfiles.nix b/nixos/modules/system/boot/systemd/tmpfiles.nix
> @@ -100,5 +100,22 @@ in
> [...]
> +      "L  /var/lock                          -    -    -    - ../run/lock"
> +      # Boot-time cleanup
> +      "R! /etc/group.lock                    -    -    -    - -"
> +      "R! /etc/passwd.lock                   -    -    -    - -"
> +      "R! /etc/shadow.lock                   -    -    -    - -"
> +      "R! /etc/mtab*                         -    -    -    - -"
> +      "R! /nix/var/nix/gcroots/tmp           -    -    -    - -"
> +      "R! /nix/var/nix/temproots             -    -    -    - -"

```
$ systemctl cat systemd-tmpfiles-setup.service | grep ^ExecStart=
ExecStart=systemd-tmpfiles --create --remove --boot --exclude-prefix=/dev
```
