From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `error: executing 'git': No such file or directory` when executing `nixos-rebuild switch` with `doas`
Date: Wed, 01 Nov 2023 13:45:24 +0000
Message-ID: <251254.c1788983645@nixpkgs.nixlore.dev>
In-Reply-To: <251254@nixpkgs.nixlore.dev>
References: <251254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251254#issuecomment-1788983645
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using a fresh install of nixos 22.11.4773.ea4c80b39be4 (Raccoon)

I get a similar error:

```
nixos-rebuild switch --max-jobs 2 --show-trace'
building Nix...
building the system configuration...
error: executing 'git': No such file or directory
error: program 'git' failed with exit code 1

       … while fetching the input 'git+file:///root/gitrepo/************'
 ```
 
 I'm just using `builtins.fetchGit`:
 ```
 (import (builtins.fetchGit {
    url = "${repoHost}/root/gitrepo/*******";
    rev = "*********";
  }) {});
  ```
  
  I solved(?) this error by just doing `nix-env -i git`.
