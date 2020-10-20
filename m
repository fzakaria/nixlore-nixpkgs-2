From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `steam-run`: impossible to use opencl inside
Date: Tue, 20 Oct 2020 12:13:29 +0000
Message-ID: <101076.c712805998@nixpkgs.nixlore.dev>
In-Reply-To: <101076@nixpkgs.nixlore.dev>
References: <101076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101076#issuecomment-712805998
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I don't know if it is of interest, but `buildFHSUserEnv` does not have this issue (I was sure that `steam-run` was built on top of `buildFHSUserEnv` but maybe not...):
```
$ nix-build -E 'let pkgs = import <nixpkgs> {}; in pkgs.buildFHSUserEnv {name="fhs"; targetPkgs=pkgs:[]; multiPkgs=pkgs:[pkgs.bash pkgs.clinfo]; runScript="bash";}'
$ result/bin/fhs 
fhs-chrootenv:leo@bestos:/tmp/n$ clinfo 
Number of platforms                               1
[...]
```
So I don't what `steam-run` adds...
