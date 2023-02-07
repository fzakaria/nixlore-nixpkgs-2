From: "Princemachiavelli" <Princemachiavelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode: cannot open terminal (posix_spawn failed: Permission denied)
Date: Tue, 07 Feb 2023 07:52:54 +0000
Message-ID: <214617.c1420339594@nixpkgs.nixlore.dev>
In-Reply-To: <214617@nixpkgs.nixlore.dev>
References: <214617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214617#issuecomment-1420339594
X-GitHub-Login: Princemachiavelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my version of the remote vscode wrapper, I was able to fix this issue by adding a symlink to the NixOS packages's spawn_helper binary.  Lines I added in  https://github.com/Princemachiavelli/nixos-vscode-ssh-fix

```
vscodeSpawnHelper = "${pkgs.vscode}/lib/vscode/resources/app/node_modules.asar.unpacked/node-pty/build/Release/spawn-helper";
find "$bin_dir" -name 'spawn-helper' -exec ln -sfT ${vscodeSpawnHelper} {} \;
```
Of course you will need pkgs.vscode to  be version >=1.75 (only in nixos-unstable currently) for it to have the patched spawn_helper binary.
