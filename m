From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pantheon.switchboard-plug-parental-controls: init at 8.0.1
Date: Sun, 10 Oct 2021 11:17:27 +0000
Message-ID: <140430.c939463699@nixpkgs.nixlore.dev>
In-Reply-To: <140430@nixpkgs.nixlore.dev>
References: <140430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140430#issuecomment-939463699
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `daemon_conf_dir` path is configured here:

https://github.com/elementary/switchboard-plug-parental-controls/blob/49355a30710be1d84e9241fd7b59e1e2d17a38ba/meson.build#L31

So i change `sysconfdir` to `/var/lib`.

Now the build fails, because the build wants to install the default config there.

When i change `sysconfdir` to `${placeholder "out"}/var/lib`, the build works again and the config is there, but it can't be changed at runtime.

Other packages have a patch to address the difference of the build-time and run-time path, but it only works when the config can be read-only.

## geoclue

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/libraries/geoclue/default.nix#L90-L91
https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/development/libraries/geoclue/add-option-for-installation-sysconfdir.patch#L53-L58

## rygel

https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/desktops/gnome/core/rygel/default.nix#L79-L80
https://github.com/NixOS/nixpkgs/blob/3b6c3bee9174dfe56fd0e586449457467abe7116/pkgs/desktops/gnome/core/rygel/add-option-for-installation-sysconfdir.patch#L9-L14

I think best solution would be when upstream would provide the default config in `datadir` (`$out/share`) and copy it to `sysconfdir` (`/etc`) at runtime.

@jtojnar what do you think is the best way to solve this? Is there an example in nixpkgs or am i the first person to do this?
