From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewalld
Date: Tue, 20 Sep 2022 12:07:52 +0000
Message-ID: <165882.c1252261461@nixpkgs.nixlore.dev>
In-Reply-To: <165882@nixpkgs.nixlore.dev>
References: <165882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/165882#issuecomment-1252261461
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

firewalld is currently packaged (https://github.com/NixOS/nixpkgs/blob/nixos-22.05/pkgs/applications/networking/firewalld/default.nix) but also unusable (at least on unstable / 22.11pre):
```
systemd[1]: firewalld.service: Service has no ExecStart=, ExecStop=, or SuccessAction=. Refusing.
```

```
# /etc/systemd/system/firewalld.service
[Unit]

[Service]
Environment="LOCALE_ARCHIVE=/nix/store/c07saix6160gvdhs78a35hmh4xxcwpc6-glibc-locales-2.35-163/lib/locale/locale-archive"
Environment="PATH=/nix/store/n95s7s6ilkjc7xwqml93acxzj6k0hsfn-coreutils-9.1/bin:/nix/store/k0kpf3r2k1d8p9h0gmx23msw3qrybkfk-findutils-4.9.0/bin:/nix/store/ix6nn9lwp2w04agkfb1wzwvcnis0mmxw-gnugrep-3.7/bin:/nix/store/5mgbisml783jj5mscxjsr4hlbmn25cyr-gnused-4.8/bin:/nix/store/hhwkvh589y34p6znr2rcv28zw9afjccj-systemd-251.4/bin:/nix/store/n95s7s6ilkjc7xwqml93acxzj6k0hsfn-coreutils-9.1/sbin:/nix/store/k0kpf3r2k1d8p9h0gmx23msw3qrybkfk-findutils-4.9.0/sbin:/nix/store/ix6nn9lwp2w04agkfb1wzwvcnis0mmxw-gnugrep-3.7/sbin:/nix/store/5mgbisml783jj5mscxjsr4hlbmn25cyr-gnused-4.8/sbin:/nix/store/hhwkvh589y34p6znr2rcv28zw9afjccj-systemd-251.4/sbin"
Environment="TZDIR=/nix/store/3sfzh696qxfjqvzn9jxcsrs1q01951pn-tzdata-2022c/share/zoneinfo"
```
