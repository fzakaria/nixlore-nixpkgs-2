From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.btrfs: 12 -> 13
Date: Mon, 26 Apr 2021 12:59:43 +0000
Message-ID: <120638.rc620272076@nixpkgs.nixlore.dev>
In-Reply-To: <120638.rc619993823@nixpkgs.nixlore.dev>
References: <120638@nixpkgs.nixlore.dev> <120638.rc619993823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120638#discussion_r620272076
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

i'm not sure what you're asking
yes, `platforms.unix` is equivalent to `platforms.unix`,
that contains more than linux and darwin

... time elapses ...

turns out buildPythonPackage defaults meta.platforms to that of the interpreter,
which seems to be `platforms.all` for python 2.7 and `linux ++ darwin` for 3.8

the content of the source bin directory all has a python3 shebangs,
so just removing the platforms line is equivalent to your linux ++ darwin line,
and stays correct if our python3 gets built for more platforms
(updating my suggestion to match)
