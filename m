From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Reduce netboot image
Date: Fri, 06 May 2022 07:20:01 +0000
Message-ID: <171666.c1119328978@nixpkgs.nixlore.dev>
In-Reply-To: <171666@nixpkgs.nixlore.dev>
References: <171666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171666#issuecomment-1119328978
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was tested on a virtual machine in the master branch. Most doc/info/man are small, so it would be difficult to significantly reduce the image size by changing just a few packages.
Compressed image size before PR:
```
-rwxr-xr-x  1 root root 705M Jan  1  1980 rescue-initrd
-r--r--r-- 1 root root 741M Jan  1  1970 /nix/store/mp8pyw38plnaxxmfmviylwj0fhh5yjim-nixos-22.05.git.088ac69e3e1-x86_64-linux.iso/iso/nixos-22.05.git.088ac69e3e1-x86_64-linux.iso
```

After PR:
```
-rwxr-xr-x  1 root root 694M Jan  1  1980 rescue-initrd
-r--r--r-- 1 root root 746M Jan  1  1970 /nix/store/pv7rixdhanb632za9ki2975x4601dmka-nixos-22.05.git.123a42f9d29-x86_64-linux.iso/iso/nixos-22.05.git.123a42f9d29-x86_64-linux.iso
```
The size of the ISO image has only changed by 5Mb, as there is man documentation.
