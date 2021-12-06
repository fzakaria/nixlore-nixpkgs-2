From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Mon, 06 Dec 2021 00:45:58 +0000
Message-ID: <147272.rc762642994@nixpkgs.nixlore.dev>
In-Reply-To: <147272.rc758831344@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.rc758831344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r762642994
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

`printf` will reuse the format string repeatedly as long as there are arguments to process, for example:

```
$ printf '%s\n' 'foo bar' 'baz'
foo bar
baz
```

Conversely, if there are too *few* arguments it will fill in an empty string, for example:

```
$ printf '%s-%s-%s\n' 'foo bar' 'baz'
foo bar-baz-
```

Relevant to this is that `"$@"` expands to *no arguments* if the argument list is empty, but `"$*"` expands to an argument no matter what:

```
$ arg_count() {
>     echo $#
> }
$ arg_count "$@"
0
$ arg_count "$*"
1
```
