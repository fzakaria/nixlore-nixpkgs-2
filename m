From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage1: run fsck on battery too
Date: Sat, 18 Dec 2021 20:39:17 +0000
Message-ID: <151156.c997281725@nixpkgs.nixlore.dev>
In-Reply-To: <151156@nixpkgs.nixlore.dev>
References: <151156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151156#issuecomment-997281725
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> has ext4 moved away from periodic checks? if so there's _really_ no reason to skip fsck ever.

i think so, at least on my raspberry pi's ext4 partition has `Maximum mount count` as `-1` which means its disabled
`sudo tune2fs -l  /dev/sda2 | grep Maximum`


> -c max-mount-counts
>        Adjust  the  number  of mounts after which the file system will be checked by
>        e2fsck(8).  If max-mount-counts is the string "random", tune2fs  will  use  a
>        random  value  between 20 and 40.  If max-mount-counts is 0 or -1, the number
>        of times the file system is mounted will be disregarded by e2fsck(8) and  the
>        kernel. 
>        Staggering  the  mount-counts at which file systems are forcibly checked will
>        avoid all file systems being checked at one time when  using  journaled  file
>        systems.
>        **Mount-count-dependent  checking is disabled by default to avoid unanticipated
>        long reboots while e2fsck does its work.**  If you  are  concerned  about  file
>        system  corruptions  caused  by potential hardware problems of kernel bugs, a
>        better solution than mount-count-dependent checking is to use the  e2scrub(8)
>        program.   This  does  require placing the file system on an LVM volume, how‐
>        ever.


weren't the long fsck's mainly a ext2 or ext3 problem instead of ext4?
