From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Tue, 30 Nov 2021 00:10:04 +0000
Message-ID: <147272.rc758831344@nixpkgs.nixlore.dev>
In-Reply-To: <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.patch.f01fe92ef7a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r758831344
X-GitHub-Login: l0b0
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

Is `-e` a good idea here? What if some arbitrary command output contains any backslashes? `echo` is also problematic since it accepts flags and even accepts *different* flags based on the shell. For example, if the first argument is `-n`:

```
$ messages=('-n' 'foo') && echo "${messages[@]}" | xxd
00000000: 666f 6f                                  foo
```

Basically, you might want to [use `printf '%s\n' "$@"` instead](https://unix.stackexchange.com/q/65803/3645).
