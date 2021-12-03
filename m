From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Fri, 03 Dec 2021 23:34:54 +0000
Message-ID: <147272.rc762344575@nixpkgs.nixlore.dev>
In-Reply-To: <147272.rc758831344@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.rc758831344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r762344575
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
> @@ -9,6 +9,28 @@ shopt -s inherit_errexit
> [...]
> +# tee is used so we still get output to the terminal
> +# check if systemd-cat exists and if systemctl exits with 0. if it does not
> +# then systemd isn't running(chroot) and we cannot use systemd-cat.
> +
> +# msg something
> +msg() {
> +  if command -v systemd-cat &>/dev/null && systemctl &>/dev/null; then
> +    echo -e "$@" | tee >(systemd-cat -t nixos-rebuild)

I think the above printf should use "$*" (single arg) instead of "$@" (multiple args).
