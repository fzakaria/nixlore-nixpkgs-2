From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mangohud:_0.4.1_=E2=86=92_0.6.1?=
Date: Wed, 12 May 2021 05:42:21 +0000
Message-ID: <122465.r657478809@nixpkgs.nixlore.dev>
In-Reply-To: <122465@nixpkgs.nixlore.dev>
References: <122465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122465#pullrequestreview-657478809
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Change looks sane

Builds, works

tested glxgears: 

```
[nix-shell:~/.cache/nixpkgs-review/pr-122465]$ mangohud glxgears
skipping config: /nix/store/5bx1vwh2v9dxbz5dss3mllrx6q5b7l0n-mesa-demos-8.4.0/bin/MangoHud.conf [ not found ]
skipping config: /home/davidak/.config/MangoHud/glxgears.conf [ not found ]
parsing config: /home/davidak/.config/MangoHud/MangoHud.conf [ ok ]
MANGOHUD: Uploading is disabled (permit_upload = 0)
Version: 4.6 
Running synchronized to the vertical refresh.  The framerate should be
approximately the same as the monitor refresh rate.
301 frames in 5.0 seconds = 60.167 FPS
300 frames in 5.0 seconds = 59.912 FPS
...
```

installing it and testing with steam

```
[nix-shell:~/.cache/nixpkgs-review/pr-122465]$ nix-env -f nixpkgs/ -iA mangohud
replacing old 'mangohud-0.4.1'
installing 'mangohud-0.6.1'
building '/nix/store/wzlswsvzpc0a0wfwzm45lvrzvp9n975w-user-environment.drv'...
created 618 symlinks in user environment
```

works with Half-Life 1 (32-bit)
works with CS:Go
works with GemCraft - Chasing Shadows (Proton, global config `MANGOHUD=1`)

Reviewed-by: davidak <davidak@users.noreply.github.com>
