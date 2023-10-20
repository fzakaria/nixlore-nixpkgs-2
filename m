From: "bphd" <bphd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [BUG]: e2fsck has unsupported feature(s): FEATURE_C12
Date: Fri, 20 Oct 2023 08:52:50 +0000
Message-ID: <229450.c1772339661@nixpkgs.nixlore.dev>
In-Reply-To: <229450@nixpkgs.nixlore.dev>
References: <229450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229450#issuecomment-1772339661
X-GitHub-Login: bphd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you encounter this too (especially on something like Raspberry), you can use the following workaround. According to [release notes](https://github.com/tytso/e2fsprogs/blob/master/doc/RelNotes/v1.47.0.txt), the feature added in version 1.47.0 is `orphan_file`. And it was also added to the list of default features for `e2fsck`. So if a filesystem was created with `e2fsck 1.47.0` then it will have this feature enabled by default.
> 
> You can disable this feature on an already-created filesystem, but it should not mounted. (You may have to boot from live-USB or something.) Disable it as follows:
> 
> 1. `tune2fs -O ^orphan_file /dev/mydevice`
> 2. `e2fsck -f /dev/mydevice`
> 
> The 2nd command will find and remove the inodes related to this feature.

Careful as in zsh `^orphan_file` develop as same as `*` (so basically all pwd files)

Maybe a patch should be made to give the 1.47.0 feature in 23.05. Or maybe a patch to automatically perform those two commands on any ext4 at boot, because actually 23.05 can't use those new filesystems as is

And maybe add # before the command to indicate that on default/normal/common systems, root rights will be needed to perform actions on /dev/*

Those are meant to be applied once, or each time 1.47.0 touch it, runs? Each NixOS 23.05 boot?
