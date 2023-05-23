From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains-toolbox: fails to start, appimage-exec.sh -w jetbrains-toolbox-extracted not such file or directory
Date: Tue, 23 May 2023 08:50:55 +0000
Message-ID: <233446.c1558837163@nixpkgs.nixlore.dev>
In-Reply-To: <233446@nixpkgs.nixlore.dev>
References: <233446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233446#issuecomment-1558837163
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking around in the `appimage` package, not much seems to have changed in the `appimage-exec.sh` for over 6 months, but last month there was a tree-wide move from `buildFHSUserEnv` -> `buildFHSEnv` and I wonder if that was responsible? 

The commit against the `appimage` package is [here](https://github.com/NixOS/nixpkgs/commit/f63a12f296b806a1b838d6fd8eef99fa65929649). 

That said, I can't seem to correlate the timing of that change and when `rambox` stopped working for me, so I wonder if there has been a change to `appImageTools` used when building the package?
