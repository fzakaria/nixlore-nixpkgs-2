From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Tue, 25 Jan 2022 19:39:15 +0000
Message-ID: <156752.rc792058108@nixpkgs.nixlore.dev>
In-Reply-To: <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev> <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#discussion_r792058108
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -562,11 +562,9 @@ sub addProfile {
>              next;
>          }
>          my $date = strftime("%F", localtime(lstat($link)->mtime));
> -        my $version =
> -            -e "$link/nixos-version"

This check can safely be removed because it's already being performed on line 560
