From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Thu, 31 Dec 2020 01:42:10 +0000
Message-ID: <98100.c752812870@nixpkgs.nixlore.dev>
In-Reply-To: <98100@nixpkgs.nixlore.dev>
References: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100#issuecomment-752812870
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Local `nixos-rebuild switch` also breaks in unexpected ways, when hostKeys points to a non-existing path.

#### Steps to reproduce

Setup networking with ssh in initramfs using `boot.initrd.network.ssh.hostKeys = [ "/path/does/not/exist" ];`.

After rebuild, we get an error like this.

```
$ sudo nixos-rebuild switch
...
building '/nix/store/b1gfc5dpvg513shgxxs40qp3h68rmfyp-stage-1-init.sh.drv'...
checking syntax
building '/nix/store/8zkmsmfakxnkh84mlca7g55gkrvqdc8x-initrd-linux-5.4.59.drv'...
55378 blocks
building '/nix/store/g55mxanzs563hg8iamlsg95cqfrdv8j6-nixos-system-taiso-20.09pre239318.c59ea8b8a0e.drv'...
updating GRUB 2 menu...
cp: cannot stat '/path/does/not/exist': No such file or directory
failed to create initrd secrets: No such file or directory
warning: error(s) occurred while switching to the new configuration
```

This seems fine as the file does not exist. And is very similar to what is described above.

But after setting `boot.initrd.network.ssh.hostKeys = [ "/the/correct/path" ];` and `nixos-rebuild`ing the build keeps failing.

```
$ sudo nixos-rebuild switch
...
building the system configuration...
updating GRUB 2 menu...
3 blocks
3 blocks
cp: cannot stat '/path/does/not/exist': No such file or directory
failed to create initrd secrets: No such file or directory
warning: error(s) occurred while switching to the new configuration
```

In order to be able to `nixos-rebuild` again I have to get rid of all old
generations that include the wrong path.

Workaround: To delete all old generations I used `sudo nix-env -p /nix/var/nix/profiles/system --delete-generations +1`.
