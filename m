From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.networkmanager.enable fails with "Detected unsafe path transition"
Date: Tue, 12 Jan 2021 07:49:44 +0000
Message-ID: <109034.c758474269@nixpkgs.nixlore.dev>
In-Reply-To: <109034@nixpkgs.nixlore.dev>
References: <109034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109034#issuecomment-758474269
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm you seem to be correct, though the actual command does return a non success exit code as well as the `warning: error(s) occurred while switching to the new configuration` message.

In other words:
```
sudo nixos-rebuild switch
building Nix...
building the system configuration...
updating GRUB 2 menu...
lsblk: /dev/mapper/no*[0-9]: not a block device
lsblk: /dev/mapper/raid*[0-9]: not a block device
lsblk: /dev/mapper/disks*[0-9]: not a block device
activating the configuration...
setting up /etc...
reloading user units for chris...
setting up tmpfiles
Detected unsafe path transition /etc → /etc/NetworkManager during canonicalization of /etc/NetworkManager.
warning: error(s) occurred while switching to the new configuration
```
Return:
```
echo $?
1
```
