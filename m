From: "senorsmile" <senorsmile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.ssh.hostKeys expects hostkey on target machine
Date: Sun, 02 Apr 2023 22:26:51 +0000
Message-ID: <98100.c1493454869@nixpkgs.nixlore.dev>
In-Reply-To: <98100@nixpkgs.nixlore.dev>
References: <98100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98100#issuecomment-1493454869
X-GitHub-Login: senorsmile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Local `nixos-rebuild switch` also breaks in unexpected ways, when hostKeys points to a non-existing path.
> 
> #### Steps to reproduce
> Setup networking with ssh in initramfs using `boot.initrd.network.ssh.hostKeys = [ "/path/does/not/exist" ];`.
> 
> After rebuild, we get an error like this.
> 
> ```
> $ sudo nixos-rebuild switch
> ...
> building '/nix/store/b1gfc5dpvg513shgxxs40qp3h68rmfyp-stage-1-init.sh.drv'...
> checking syntax
> building '/nix/store/8zkmsmfakxnkh84mlca7g55gkrvqdc8x-initrd-linux-5.4.59.drv'...
> 55378 blocks
> building '/nix/store/g55mxanzs563hg8iamlsg95cqfrdv8j6-nixos-system-taiso-20.09pre239318.c59ea8b8a0e.drv'...
> updating GRUB 2 menu...
> cp: cannot stat '/path/does/not/exist': No such file or directory
> failed to create initrd secrets: No such file or directory
> warning: error(s) occurred while switching to the new configuration
> ```
> 
> This seems fine as the file does not exist. And is very similar to what is described above.
> 
> But after setting `boot.initrd.network.ssh.hostKeys = [ "/the/correct/path" ];` and `nixos-rebuild`ing the build keeps failing.
> 
> ```
> $ sudo nixos-rebuild switch
> ...
> building the system configuration...
> updating GRUB 2 menu...
> 3 blocks
> 3 blocks
> cp: cannot stat '/path/does/not/exist': No such file or directory
> failed to create initrd secrets: No such file or directory
> warning: error(s) occurred while switching to the new configuration
> ```
> 
> In order to be able to `nixos-rebuild` again I have to get rid of all old generations that include the wrong path.
> 
> Workaround: To delete all old generations I used `sudo nix-env -p /nix/var/nix/profiles/system --delete-generations +1`.

I just had the exact same issue on a local machine, and deleting the older generation worked.  

EDIT: It only worked to rebuild with boot.initrd.network.ssh removed and restarted.  Once I added it back and pointed to a key that does exist, it still gives an error about not being able to find the old nonexisting key. 

EDIT 2: It seems that I had to delete another generation back and rebuild again.  Now working.
