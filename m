From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell fails to compile in home directory but not in /tmp?!
Date: Fri, 05 Nov 2021 10:15:57 +0000
Message-ID: <144619.c961774459@nixpkgs.nixlore.dev>
In-Reply-To: <144619@nixpkgs.nixlore.dev>
References: <144619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144619#issuecomment-961774459
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even the environment in nix-shell are identical:
```
[leo@bestos:/tmp/bbb]$ nix-shell

[nix-shell:/tmp/bbb]$ env > /tmp/env_bbb_shell

[nix-shell:/tmp/bbb]$ 
exit

[leo@bestos:/tmp/bbb]$ cd ~/aaa

[leo@bestos:~/aaa]$ nix-shell

[nix-shell:~/aaa]$ env > /tmp/env_aaa_shell 

[nix-shell:~/aaa]$ diff /tmp/env_aaa_shell /tmp/env_bbb_shell 
41c41
< PWD=/home/leo/aaa
---
> PWD=/tmp/bbb
165c165
< OLDPWD=/tmp/bbb
---
> OLDPWD=/home/leo/aaa
```
