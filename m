From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: 5.15.0 -> 5.15.1
Date: Sat, 07 Nov 2020 00:36:37 +0000
Message-ID: <102216.c723360111@nixpkgs.nixlore.dev>
In-Reply-To: <102216@nixpkgs.nixlore.dev>
References: <102216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102216#issuecomment-723360111
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First I applied a patch made of #102594 on top of `nixos-unstable`, it fixed dark theme for `vlc` and `psi-plus` for me but not `audacious`. Then I applied also this PR:
```sh
(set -eo pipefail && curl --fail -Ls https://github.com/NixOS/nixpkgs/pull/102216.patch | git apply)
```
And this also fixed `audacious` for me.
![2020-11-07 02-32-48](https://user-images.githubusercontent.com/799353/98426460-906fc680-20a1-11eb-98e7-4284fe2ecb8c.png)
I rebuilt the system by this command (while being in a directory of `nixpkgs` repository):
``` sh
sudo nixos-rebuild switch -I nixpkgs="$PWD"
```
I didn’t test this MR without #102594 yet.
