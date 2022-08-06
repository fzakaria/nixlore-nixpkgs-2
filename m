From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: smartd: notification scripts are broken
Date: Sat, 06 Aug 2022 21:43:40 +0000
Message-ID: <185095.c1207287016@nixpkgs.nixlore.dev>
In-Reply-To: <185095@nixpkgs.nixlore.dev>
References: <185095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185095#issuecomment-1207287016
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you have the `enableMail` set to true for [`pkgs.smartmontools`](https://github.com/NixOS/nixpkgs/blob/168d1c578909dc143ba52dbed661c36e76b12b36/pkgs/tools/system/smartmontools/default.nix#L5) (or `pkgs.zfs`, which also overrides it for `pkgs.smartmontools`)? `--with-scriptpath` is correctly specified in that case.

I don't have `enableMail` in my configuration.nix. (Unless it's being set indirectly via some other option.)

> Is `PATH` set in `smartd_warning.sh`? It should be located in `$NIX_STORE/$HASH-smartmontools-7.3/etc/smartd_warning.sh`.

```
$ grep PATH= $(nix-store -qR /run/current-system | grep smartmontools)/etc/smartd_warning.sh
export PATH="/usr/local/bin:/usr/bin:/bin"
```

I happen to have other smartmontools store paths on this machine (because it's a binary cache for my machines), with different PATH=:

```
$ grep PATH= $(find /nix/store/*smartmontools* -name smartd_warning.sh)
/nix/store/6jwgd6pffpyx60c3x8z2qwnxxs7zw5qr-smartmontools-7.2/etc/smartd_warning.sh:export PATH="/nix/store/z5md9v0hqnmjgfgli3all91rnbfw3886-inetutils-1.9.4/bin:/nix/store/zj226fb9pmvwxigsrlg6a9arjr63vakj-mailutils-3.12/bin"
/nix/store/9q7kjh24m1kfdbzxxzphdbiqsq1ym1gf-smartmontools-7.2/etc/smartd_warning.sh:export PATH="/usr/local/bin:/usr/bin:/bin"
/nix/store/hk6jq97njg4kwa6qk1albkc1dv1a5821-smartmontools-7.2/etc/smartd_warning.sh:export PATH="/usr/local/bin:/usr/bin:/bin"
/nix/store/q2287dh4dczz34wks7z5lv7kfdyvr31m-smartmontools-7.2/etc/smartd_warning.sh:export PATH="/nix/store/vgzqshafzxfynkc0y5gqw8vlj67kwpvy-inetutils-1.9.4/bin"
/nix/store/zvryxpd0avn6f0qw3brb0zcsg7l38xir-smartmontools-7.2/etc/smartd_warning.sh:export PATH="/nix/store/z5md9v0hqnmjgfgli3all91rnbfw3886-inetutils-1.9.4/bin"
```
