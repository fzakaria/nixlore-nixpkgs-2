From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: todoist-electron had been broken recently on 21.11-beta
Date: Wed, 15 Dec 2021 16:51:09 +0000
Message-ID: <147319.c994975222@nixpkgs.nixlore.dev>
In-Reply-To: <147319@nixpkgs.nixlore.dev>
References: <147319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147319#issuecomment-994975222
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
~ on ☁️  (eu-west-1)
❯ cat $(which todoist-electron)
#! /nix/store/l0wlqpbsvh1pgvhcdhw7qkka3d31si7k-bash-5.1-p8/bin/bash -e
export LD_LIBRARY_PATH='/nix/store/c9f15p1kwm0mw5p13wsnvd1ixrhbhb12-gcc-10.3.0-lib/lib:/nix/store/5zfwh3wmvm0xny4pxvmy3sa1wbfxcsii-libsecret-0.20.4/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH
exec "/nix/store/bp7g8pf1fmaajkjpppg9facm1hdzkn4f-electron-16.0.2/bin/electron"  /nix/store/a6blg401n4h5av0g3z0w8vscs4y1ml6p-todoist-electron-1.0.1/share/todoist-electron/resources/app.asar "$@"

~ on ☁️  (eu-west-1)
❯ export LD_LIBRARY_PATH='/nix/store/c9f15p1kwm0mw5p13wsnvd1ixrhbhb12-gcc-10.3.0-lib/lib:/nix/store/5zfwh3wmvm0xny4pxvmy3sa1wbfxcsii-libsecret-0.20.4/lib'${LD_LIBRARY_PATH:+':'}$LD_LIBRARY_PATH

~ on ☁️  (eu-west-1)
❯ todoist-electron
[245101:1215/165041.935393:FATAL:double_fork_and_exec.cc(131)] execv /nix/store/bp7g8pf1fmaajkjpppg9facm1hdzkn4f-electron-16.0.2/lib/electron/chrome_crashpad_handler: No such file or directory (2)
<hangs here>
^C 

~ on ☁️  (eu-west-1) took 5s
❯

```
