From: "ners" <ners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssdfs-utils: init at 4.27
Date: Tue, 23 May 2023 08:31:51 +0000
Message-ID: <233413.rc1201795182@nixpkgs.nixlore.dev>
In-Reply-To: <233413.rc1200751548@nixpkgs.nixlore.dev>
References: <233413@nixpkgs.nixlore.dev> <233413.rc1200751548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233413#discussion_r1201795182
X-GitHub-Login: ners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4050,6 +4050,8 @@ with pkgs;
>  
>    btrfs-snap = callPackage ../tools/filesystems/btrfs-snap { };
>  
> +  ssdfs-utils = callPackage ../tools/filesystems/ssdfs-utils { };

Good catch. I also wasn't sure which of the two to use. I ended up going with what the upstream author seems to intend:
 - commit messages reference `ssdfs-utils`: https://github.com/dubeyko/ssdfs-tools/commits/master
 - the name of the autoconf project is `ssdfs-utils`: https://github.com/dubeyko/ssdfs-tools/blob/master/configure.ac#L6
 - source files reference `ssdfs-utils`: https://github.com/dubeyko/ssdfs-tools/blob/master/lib/compression.c#L3

Incidentally, the autoconf file also seems to be the only source of truth for the version. :upside_down_face:
