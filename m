From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to "make" wifi drivers
Date: Sat, 14 Nov 2020 09:52:09 +0000
Message-ID: <103792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103792
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have some linux drivers for a Realtek wifi card. There is a simple bash script which gets the kernel version and architecture and runs the make command. I know some nixos and that it does things differently by softlinking them into the nix store.

I installed pkgs.gnumake and run the make command. The make command could not find the linux headers, so I installed those. But 'make' still could not find linux headers in appropriate place (as it does not know about nix store), I guess it is because of softlinking. Below is output of the bash script:

`
make ARCH=x86_64 CROSS_COMPILE= -C /lib/modules/5.4.75/build M=/home/rajat/Downloads/Linux/a/a1/driver/rtl8821CU_WiFi_linux_v5.2.5.3_24795.20171031_COEX20170310-1212  modules
make[1]: *** /lib/modules/5.4.75/build: No such file or directory.  Stop.
make: *** [Makefile:1893: modules] Error 2
##################################################
Compile make driver error: 2
Please check error Mesg
##################################################
`

Here's a link to drivers I am trying to install: https://drive.google.com/file/d/1WV9pv6aahT-s4J-nSZU_ne3c07r0kCUC/view?usp=sharing

So how do you "make" packages the nix way?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/103792
