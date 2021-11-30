From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Tue, 30 Nov 2021 00:14:26 +0000
Message-ID: <147272.rc758833155@nixpkgs.nixlore.dev>
In-Reply-To: <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r758833155
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -9,6 +9,28 @@ shopt -s inherit_errexit
> [...]
> +# 'journalctl -t nixos-rebuild' to inspect
> +# tee is used so we still get output to the terminal
> +# check if systemd-cat exists and if systemctl exits with 0. if it does not
> +# then systemd isn't running(chroot) and we cannot use systemd-cat.
> +
> +# msg something
> +msg() {
> +  if command -v systemd-cat &>/dev/null && systemctl &>/dev/null; then

[`command -v` might be better as `type`](https://unix.stackexchange.com/q/85249/3645). Also, what is the purpose of the `systemctl` command here? If it's just to check whether that command exists, it's pretty slow. You might want to use `type systemctl`.
