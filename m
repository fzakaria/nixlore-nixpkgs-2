From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/grub: Show more info in the generation chooser
Date: Fri, 23 Dec 2022 00:39:29 +0000
Message-ID: <156752.rc1055954803@nixpkgs.nixlore.dev>
In-Reply-To: <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
References: <156752@nixpkgs.nixlore.dev> <156752.patch.58007796fbcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156752#discussion_r1055954803
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -562,11 +562,18 @@ sub addProfile {
> [...]
>          }
>          my $date = strftime("%F", localtime(lstat($link)->mtime));
> -        my $version =
> -            -e "$link/nixos-version"
> -            ? readFile("$link/nixos-version")
> -            : basename((glob(dirname(Cwd::abs_path("$link/kernel")) . "/lib/modules/*"))[0]);
> -        addEntry("NixOS - Configuration " . nrFromGen($link) . " ($date - $version)", $link);
> +        my $nixos_version = readFile("$link/nixos-version");

Hrm, maybe it would be nice to add a way to replace NixOS with a vanity name on top of the nixos-version symlink? 
Possibly out of scope since it requires adding an option to the module and behavior to match in other generators though, but if you want to do it it might be a good idea.
 Could also allow for an additional custom string for additional infos
