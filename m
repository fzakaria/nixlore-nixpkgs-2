From: "jiegec" <jiegec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libvirt: can't run EFI VMs on aarch64-darwin
Date: Tue, 08 Nov 2022 00:51:57 +0000
Message-ID: <200104.c1306448112@nixpkgs.nixlore.dev>
In-Reply-To: <200104@nixpkgs.nixlore.dev>
References: <200104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200104#issuecomment-1306448112
X-GitHub-Login: jiegec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I also encountered this issue, and have to use the following workaround:
```xml
  <os>
    <type arch='aarch64' machine='virt-7.1'>hvm</type>
    <loader readonly='yes' secure='no' type='pflash'>/Volumes/Data/VMs/Debian/pflash0.img</loader>
    <nvram>/Volumes/Data/VMs/Debian/pflash1.img</nvram>
    <boot dev='hd'/>
  </os>
```
And `dd`-ing the efi firmware & vars manually.

Fixing this bug can lead to great user experience: virt-manager can work out of box.
