From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Mon, 29 Nov 2021 23:10:41 +0000
Message-ID: <147272.rc758806494@nixpkgs.nixlore.dev>
In-Reply-To: <147272.rc757954955@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.rc757954955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r758806494
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -8,6 +8,24 @@ shopt -s inherit_errexit
> [...]
> +# 'journalctl -t nixos-rebuild' to inspect
> +# tee is used so we still get output to the terminal
> +# check if systemd-cat exists and if systemctl exits with 0. if it does not
> +# then systemd isn't running(chroot) and we cannot use systemd-cat.
> +command -v systemd-cat &>/dev/null && systemctl &>/dev/null && exec 3> >(tee >(systemd-cat -t nixos-rebuild)) || exec 3>&1
> +
> +msg() {
> +  echo -e "$@" 1>&3 2>&3

if we just use systemd-cat without tee then the output wont be visible in stdout
