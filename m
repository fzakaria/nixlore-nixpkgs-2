From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Mon, 26 Apr 2021 06:00:36 +0000
Message-ID: <120638.rc619993823@nixpkgs.nixlore.dev>
In-Reply-To: <120638.patch.016cf922fcdd@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev> <120638.patch.016cf922fcdd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#discussion_r619993823
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/btrfs/default.nix b/pkgs/development/python-modules/btrfs/default.nix
> @@ -1,22 +1,31 @@
> [...]
> +
>    meta = with lib; {
>      description = "Inspect btrfs filesystems";
>      homepage = "https://github.com/knorrie/python-btrfs";
>      license = licenses.lgpl3Plus;
> -    platforms = platforms.linux;
> -    maintainers = [ maintainers.evils ];
> +    platforms = platforms.linux ++ platforms.darwin;

if `btrfs-space-calculator` is useful on darwin, any reason to think it's not useful on all unix systems?

edit: no line == python.meta.platforms == linux ++ darwin for python3, which is what the executables use

```suggestion
```
