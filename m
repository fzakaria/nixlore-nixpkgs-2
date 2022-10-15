From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add note/warning about wipefs if older filesystem signatures were left during installation
Date: Sat, 15 Oct 2022 09:43:53 +0000
Message-ID: <193929.c1279707338@nixpkgs.nixlore.dev>
In-Reply-To: <193929@nixpkgs.nixlore.dev>
References: <193929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193929#issuecomment-1279707338
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @fricklerhandwerk, I've actually gotten around writing some changes but, the error I faced was specific to NixOS, especially around installing grub, the Perl `grub-install.pl` script, was shown in the error, thus, there are 2 ways we can actually fix the issue.

Either, [we just recommend it in the error message in `grub-install.pl`](https://github.com/NixOS/nixpkgs/commit/c476d2f592f5fc4ccca10da4d8f45c7d15eb8c5a#diff-f8131e5d1afef2f52bb7cba22daff75425060b13edb13d6fea38a5b7fa676136) that a `wipefs -a /dev/deviceX` be run and the partition be remade with `mkfs` or whatever was used to make it then try again `nixos-install`, I can open a PR for this change.

Or we don't do the above and update the documentation of NixOS precisely.

Or, I'll try to reproduce this issue under ArchLinux and add the previewed change I show at the end of this. 

I will give a try to reproduce the issue under ArchLinux inside a VM for instance and precise everything in the ArchWiki.
Here is the exact error I faced : 
![image](https://user-images.githubusercontent.com/14914796/195979631-89317ec9-3c6a-4329-bedb-dddd5ea7e309.png)

Here is a preview of the change, I've begun writing for the ArchWiki (I know that the `grub-install` binary is not used directly on NixOS, I've looked at the code of GRUB quickly in order to see what the `grub-install` binary does, and it doesn't call `blkid` I think) : 
![image](https://user-images.githubusercontent.com/14914796/195979572-68fe4e27-673d-411a-abd5-fbb72b7d8df7.png)
