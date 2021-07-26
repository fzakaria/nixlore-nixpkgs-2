From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecwolf: init at 1.3.3
Date: Mon, 26 Jul 2021 21:26:25 +0000
Message-ID: <131593.c887039038@nixpkgs.nixlore.dev>
In-Reply-To: <131593@nixpkgs.nixlore.dev>
References: <131593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131593#issuecomment-887039038
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should in the result folder be another directory? Usually there's immediately the bin/ (or other directories):
> 
> ```
> $ tree -l results/
> results/
> └── ecwolf -> /nix/store/ing5vrkaj3ilv6m0wfk7s120kyrd68l1-ecwolf-1.3.3
>     ├── bin
>     │   └── ecwolf
>     └── share
>         ├── applications
>         │   └── ecwolf.desktop
>         └── ecwolf
>             └── ecwolf.pk3
> 
> 5 directories, 3 files
> ```

Not sure what you mean with this suggestion. Do you suggest splitting the derivation into multiple outputs so that there's a `bin` output? If that's what you mean, then it would not make much sense for this package, because the `ecwolf` executable can't work without the presence of the `ecwolf.pk3` file (and the pk3 file is also not very useful on its own). Without my `sed` instruction the executable expects it to reside in the same base directory.

This pk3 file is not used for game data or something. It is some kind of leftover from integrating code/functionality from the zdoom port -- you still have to copy your *.wl6 files (Wolf3D) or *.sod files (Spear of Destiny) files to the `~/.config/ecwolf` folder yourself.
