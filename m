From: "madelynnblue" <madelynnblue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode: cannot open terminal (posix_spawn failed: Permission denied)
Date: Mon, 06 Feb 2023 19:35:12 +0000
Message-ID: <214617.c1419639097@nixpkgs.nixlore.dev>
In-Reply-To: <214617@nixpkgs.nixlore.dev>
References: <214617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214617#issuecomment-1419639097
X-GitHub-Login: madelynnblue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think there's a variant of this issue also present when using vscode remote dev. From a mac client (have also repro'd from a Windows client), I'm connecting to a nixos remote host. Nixos doesn't have the vscode package installed (so the above patch doesn't do anything). But I then run:

```
fd spawn-helper ~/.vscode-server | xargs chmod +x
```

To find and fix perms for the spawn-helper file. Verifying that:

```
~/scratch/nix@work (main)$ fd spawn-helper ~/.vscode*
/home/mjibson/.vscode-server/bin/e2816fe719a4026ffa1ee0189dc89bdfdbafb164/node_modules/node-pty/build/Release/spawn-helper
~/scratch/nix@work (main)$ ls -l /home/mjibson/.vscode-server/bin/e2816fe719a4026ffa1ee0189dc89bdfdbafb164/node_modules/node-pty/build/Release/spawn-helper
-rwxr-xr-x 1 mjibson users 13688 Feb  1 07:57 /home/mjibson/.vscode-server/bin/e2816fe719a4026ffa1ee0189dc89bdfdbafb164/node_modules/node-pty/build/Release/spawn-helper
```

so it's definitely setting +x on the only instance of spawn-helper in the vscode remote binaries. After all this, there's no change from the reported behavior in this issue. Starting a terminal closes the pane immediately, and the Window output pane still contains

```
2023-02-06 14:27:26.663 [warning] The terminal process failed to launch: A native exception occurred during launch (posix_spawn failed: No such file or directory).
```
