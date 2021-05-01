From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Sat, 01 May 2021 21:27:45 +0000
Message-ID: <120289.rc624568154@nixpkgs.nixlore.dev>
In-Reply-To: <120289.rc618927128@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.rc618927128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r624568154
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
> @@ -12,22 +13,27 @@ buildPythonPackage rec {
> [...]
>  
> -  propagatedBuildInputs = [ alsaUtils libnotify loguru which ];
> +  propagatedBuildInputs = [ loguru which ]
> +    ++ lib.optionals stdenv.isLinux [ alsaUtils libnotify ];
>  
> -  checkInputs = [ alsaUtils libnotify pytest which ];
> +  checkInputs = [ pytest which ]
> +    ++ lib.optionals stdenv.isLinux [ alsaUtils libnotify ];

My suggestion would be dropping these non-Python deps from propagatedBuildInputs and checkInputs, and then applying a Linux-only patch to swap out https://github.com/ms7m/notify-py/blob/master/notifypy/os_notifiers/linux.py#L33-L59 for functions which just statically return the paths to the binaries (i.e. "${alsaUtils}/bin/aplay" and "${libnotify}/bin/notify-send")
