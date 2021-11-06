From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: fix --install-bootloader
Date: Sat, 06 Nov 2021 11:17:00 +0000
Message-ID: <144429.rc744113716@nixpkgs.nixlore.dev>
In-Reply-To: <144429.patch.bc5a610cb7a0@nixpkgs.nixlore.dev>
References: <144429@nixpkgs.nixlore.dev> <144429.patch.bc5a610cb7a0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144429#discussion_r744113716
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -100,7 +100,7 @@ while [ "$#" -gt 0 ]; do
>          shift 1
>          ;;
>        --use-remote-sudo)
> -        maybeSudo=(sudo --)
> +        maybeSudo=(sudo --preserve-env=NIXOS_INSTALL_BOOTLOADER --)

perhaps something like this in case we add more vars?
```
# comma separated list of vars to preserve when using sudo
preservedSudoVars="NIXOS_INSTALL_BOOTLOADER"
```

```
        maybeSudo=(sudo  --preserve-env=$preservedSudoVars --)
```
