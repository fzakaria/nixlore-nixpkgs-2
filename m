From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Fri, 23 Apr 2021 05:12:37 +0000
Message-ID: <120289.rc618941873@nixpkgs.nixlore.dev>
In-Reply-To: <120289.rc618927128@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.rc618927128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r618941873
X-GitHub-Login: austinbutler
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

As a test removed `alsaUtils` and `libnotify` from `propagatedBuildInputs` and it then fails to run.
```sh
❯ result/bin/notifypy --title test --message test --applicationName test --soundPath ~/Downloads/glass_ping-Go445-1207030150.wav
which: no notify-send in (/nix/store/d44wd6n98f93hjr6q1d1phhh1hw7a17d-python3-3.8.8/bin:/nix/store/dhp5sw5g7b35xxv5d2411m0h1qckl495-python3.8-notify-py-0.3.1/bin:/nix/store/c0i69hngm020s610kkh6jlhgjjvn6w12-which-2.21/bin:/run/wrappers/bin:/home/austin/.local/share/flatpak/exports/bin:/var/lib/flatpak/exports/bin:/home/austin/.nix-profile/bin:/etc/profiles/per-user/austin/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin)
Traceback (most recent call last):
  File "/nix/store/dhp5sw5g7b35xxv5d2411m0h1qckl495-python3.8-notify-py-0.3.1/bin/.notifypy-wrapped", line 9, in <module>
    sys.exit(entry())
  File "/nix/store/dhp5sw5g7b35xxv5d2411m0h1qckl495-python3.8-notify-py-0.3.1/lib/python3.8/site-packages/notifypy/cli.py", line 86, in entry
    Notify(
  File "/nix/store/dhp5sw5g7b35xxv5d2411m0h1qckl495-python3.8-notify-py-0.3.1/lib/python3.8/site-packages/notifypy/notify.py", line 73, in __init__
    self._notifier = self._notifier_detect(**kwargs)
  File "/nix/store/dhp5sw5g7b35xxv5d2411m0h1qckl495-python3.8-notify-py-0.3.1/lib/python3.8/site-packages/notifypy/os_notifiers/linux.py", line 22, in __init__
    raise BinaryNotFound("notify-send")
notifypy.exceptions.BinaryNotFound: Unable to find required notify-send. Please check if it's installed.
```
