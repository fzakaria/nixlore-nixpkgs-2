From: "ifd3f" <ifd3f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Tue, 19 Apr 2022 01:39:32 +0000
Message-ID: <166858.c1101909507@nixpkgs.nixlore.dev>
In-Reply-To: <166858@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#issuecomment-1101909507
X-GitHub-Login: ifd3f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @astralbijection Have you set specific parameters to enable ZFS on your fork branch ?

It's run on my server and other machines. Here is essentially what I use, which is roughly taken from https://nixos.wiki/wiki/NixOS_on_ZFS

```nix
{
    boot = {                                    
        initrd.supportedFilesystems = [ "zfs" ];  
        loader.grub.copyKernels = true;           
        supportedFilesystems = [ "zfs" ];         
        zfs.requestEncryptionCredentials = true;  
    };                                          
    services.zfs = {                            
        autoScrub.enable = true;                  
        autoSnapshot.enable = true;               
    };  
}
```
