From: "imlonghao" <imlonghao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] borgmatic: expose backup frequency interval
Date: Tue, 24 Jan 2023 02:59:06 +0000
Message-ID: <208841.rc1084775897@nixpkgs.nixlore.dev>
In-Reply-To: <208841.rc1084633466@nixpkgs.nixlore.dev>
References: <208841@nixpkgs.nixlore.dev> <208841.rc1084633466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208841#discussion_r1084775897
X-GitHub-Login: imlonghao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/borgmatic/default.nix b/pkgs/tools/backup/borgmatic/default.nix
> @@ -33,12 +33,11 @@ python3Packages.buildPythonApplication rec {
>        --bash <($out/bin/borgmatic --bash-completion)
> 
>      mkdir -p $out/lib/systemd/system
> -    cp sample/systemd/borgmatic.timer $out/lib/systemd/system/

As I understand, using startAt and timer are equivalent.
```
systemd.services.<name>.startAt

Automatically start this unit at the given date/time, which must be in the format described in [systemd.time(7)](https://www.freedesktop.org/software/systemd/man/systemd.time.html). This is equivalent to adding a corresponding timer unit with OnCalendar set to the value given here.
```
For example, https://github.com/NixOS/nixpkgs/blob/nixos-22.11/nixos/modules/services/misc/gitlab.nix#L1491
