From: "gaykitty" <gaykitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jetbrains-toolbox: fails to start, appimage-exec.sh -w jetbrains-toolbox-extracted not such file or directory
Date: Wed, 24 May 2023 08:41:18 +0000
Message-ID: <233446.c1560694775@nixpkgs.nixlore.dev>
In-Reply-To: <233446@nixpkgs.nixlore.dev>
References: <233446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233446#issuecomment-1560694775
X-GitHub-Login: gaykitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having the same problem with the program sonixd, which is also an appimage. I tracked the breakage down to this change, in the file call `<hash>-sonixd-0.15.5-init`. The final line changes from
```
exec appimage-exec.sh -w /nix/store/v0m3rzah3z2qghr9dls05gwn8pzjczq5-sonixd-0.15.5-extracted -- "$@"
```
to
```
exec 'appimage-exec.sh -w /nix/store/v0m3rzah3z2qghr9dls05gwn8pzjczq5-sonixd-0.15.5-extracted --' "$@"
```
If the single quotes around the call to `appimage-exec.sh` are remove, the program is able to launch again. I have not yet figured out what change in the nix source lead to this change in the outputted script.
