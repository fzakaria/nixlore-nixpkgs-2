From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.notify-py: fix build on Darwin
Date: Fri, 23 Apr 2021 04:39:19 +0000
Message-ID: <120289.rc618932648@nixpkgs.nixlore.dev>
In-Reply-To: <120289.rc618927128@nixpkgs.nixlore.dev>
References: <120289@nixpkgs.nixlore.dev> <120289.rc618927128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120289#discussion_r618932648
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

Seems to work fine:

```sh
❯ result/bin/notifypy --title test --message test --applicationName test --soundPath ~/Downloads/glass_ping-Go445-1207030150.wav
```

On Gnome I see the popup notification and hear the sound.
