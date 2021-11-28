From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Sun, 28 Nov 2021 21:36:49 +0000
Message-ID: <147272.rc757954457@nixpkgs.nixlore.dev>
In-Reply-To: <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r757954457
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -8,6 +8,24 @@ shopt -s inherit_errexit
> [...]
> +
> +# open a new file descriptor called 3
> +# save all '1>&3 2>&3' or piped to msgPipe or 'msg message' to systemd journal
> +# 'journalctl -t nixos-rebuild' to inspect
> +# tee is used so we still get output to the terminal
> +# check if systemd-cat exists and if systemctl exits with 0. if it does not
> +# then systemd isn't running(chroot) and we cannot use systemd-cat.
> +command -v systemd-cat &>/dev/null && systemctl &>/dev/null && exec 3> >(tee >(systemd-cat -t nixos-rebuild)) || exec 3>&1

I'd find this much easier to read as

```
if command -v systemd-cat &>/dev/null && systemctl &>/dev/null
then
    exec 3> >(tee >(systemd-cat -t nixos-rebuild))
else
    exec 3>&1
fi
```

but see below.
