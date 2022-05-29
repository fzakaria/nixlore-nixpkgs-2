From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/doc: improve install instructions
Date: Sun, 29 May 2022 19:54:58 +0000
Message-ID: <175128.rc884317155@nixpkgs.nixlore.dev>
In-Reply-To: <175128.rc884316418@nixpkgs.nixlore.dev>
References: <175128@nixpkgs.nixlore.dev> <175128.rc884316418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884317155
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/installation/installing-usb.section.xml b/nixos/doc/manual/from_md/installation/installing-usb.section.xml
> @@ -1,35 +1,82 @@
> [...]
> -/dev/diskN (external, physical):
> -   #:                       TYPE NAME                    SIZE       IDENTIFIER
> -[..]
> -$ diskutil unmountDisk diskN
> -Unmount of all volumes on diskN was successful
> -$ sudo dd if=nix.iso of=/dev/rdiskN bs=1M
> +sudo umount /dev/sdX*
> +sudo dd if=&lt;path-to-image&gt; of=/dev/sdX bs=4M

We  discussed the command before: https://github.com/NixOS/nixpkgs/pull/175128#discussion_r884184464

@samueldr what do you think about `progress`? would it be safe to add
