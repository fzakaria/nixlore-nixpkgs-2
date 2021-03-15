From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: stop reading from /etc/systemd-mutable
Date: Mon, 15 Mar 2021 13:48:44 +0000
Message-ID: <112891.c799434158@nixpkgs.nixlore.dev>
In-Reply-To: <112891@nixpkgs.nixlore.dev>
References: <112891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112891#issuecomment-799434158
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the environment variable has to be set when calling the systemd executable. For us this happens in `modules/system/boot/{stage-2-init.sh,stage-2.nix}`

```
# Start systemd.
echo "starting systemd..."
PATH=/run/current-system/systemd/lib/systemd:@fsPackagesPath@ \
    LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive \
    exec @systemdExecutable@
```

We could change this to:
```
# Start systemd.
echo "starting systemd..."
SYSTEMD_UNIT_PATH=@systemdUnitPath@ PATH=/run/current-system/systemd/lib/systemd:@fsPackagesPath@ \
    LOCALE_ARCHIVE=/run/current-system/sw/lib/locale/locale-archive \
    exec @systemdExecutable@

```

and adding a `boot.systemdUnitPath` option

Obviously `systemctl daemon-reexec` won't restart `stage2-init.sh` so indeed reboot is required for it to take effect. But I think the fact we put the option under the `boot.` namespace signifies this well to to the user.
