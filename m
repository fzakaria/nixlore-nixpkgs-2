From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Tue, 27 Apr 2021 01:52:09 +0000
Message-ID: <120638.rc620786877@nixpkgs.nixlore.dev>
In-Reply-To: <120638.rc619993823@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev> <120638.rc619993823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#discussion_r620786877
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

i'm not sure
on the one hand, if you use it on darwin and are willing to maintain that aspect of the package, it could be fine
on the other hand, even if you conditionally add the other scripts, presumably the python module itself is still useless on darwin, this could cause confusion
running a python script is somewhat trivial, so the cost of not providing it on darwin is small
