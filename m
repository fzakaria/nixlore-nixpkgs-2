From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `swapDevices` doesn't create a proper swapfile on btrfs
Date: Mon, 31 Jan 2022 22:17:26 +0000
Message-ID: <156829.c1026267989@nixpkgs.nixlore.dev>
In-Reply-To: <156829@nixpkgs.nixlore.dev>
References: <156829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156829#issuecomment-1026267989
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same `Failed to activate swap /swapfile.` issue. I already tried disabling copy-on-write for the partition but it still fails:
```
warning: the following units failed: \x2eswap-swapfile.swap

× \x2eswap-swapfile.swap - /.swap/swapfile
     Loaded: loaded (/etc/fstab; generated)
     Active: failed (Result: exit-code) since Mon 2022-01-31 22:55:53 CET; 11ms ago
       What: /.swap/swapfile
       Docs: man:fstab(5)
             man:systemd-fstab-generator(8)
         IP: 0B in, 0B out
        CPU: 1ms

Jan 31 22:55:53 felix-nixos systemd[1]: Activating swap /.swap/swapfile...
Jan 31 22:55:53 felix-nixos swapon[314309]: swapon: /.swap/swapfile: swapon failed: Invalid argument
Jan 31 22:55:53 felix-nixos systemd[1]: \x2eswap-swapfile.swap: Swap process exited, code=exited, status=255/EXCEPTION
Jan 31 22:55:53 felix-nixos systemd[1]: \x2eswap-swapfile.swap: Failed with result 'exit-code'.
Jan 31 22:55:53 felix-nixos systemd[1]: Failed to activate swap /.swap/swapfile.
warning: error(s) occurred while switching to the new configuration
```

I also still get the `swapfile must not be copy-on-write` warning like @1sixth, even though I added the `nodatacow` attribute to my mount options (afterwards).

My current swap configuration can be found [here](https://gitlab.com/felschr/nixos-config/-/blob/b1aa0d977144b38677021df2495158ed301cbd55/hardware/felix-nixos.nix).
