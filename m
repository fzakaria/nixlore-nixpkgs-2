From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't install python27Packages.virtualenv
Date: Sun, 06 Mar 2022 02:25:05 +0000
Message-ID: <162957.c1059880770@nixpkgs.nixlore.dev>
In-Reply-To: <162957@nixpkgs.nixlore.dev>
References: <162957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162957#issuecomment-1059880770
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

rolling back 10 000 commits 
then the error we get is
```
nix build ".#python27Packages.virtualenv"
error: platformdirs-2.4.0 not supported for interpreter python2.7
```

which is because of d9674e2c038b3cef594f5fdef917870d4ca08fc5
so we need to do `git checkout d9674e2c038b3cef594f5fdef917870d4ca08fc5~1` to rollback to the commit before that
then when we need to compile some packages so rollback to about `d9674e2c038b3cef594f5fdef917870d4ca08fc5~300` to utilize the binary cache to not have to compile anything  

so please rollback to 778525fd49bc8a68d9b5b88314b5af1786736c3b if you need to use python27Packages.virtualenv as we're currently trying to remove python2 https://github.com/NixOS/nixpkgs/projects/27
