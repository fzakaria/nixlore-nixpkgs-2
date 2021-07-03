From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing any gcc version also installs version 10 and defaults to the latter
Date: Sat, 03 Jul 2021 02:13:30 +0000
Message-ID: <127249.c873328835@nixpkgs.nixlore.dev>
In-Reply-To: <127249@nixpkgs.nixlore.dev>
References: <127249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127249#issuecomment-873328835
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

which looking at the commit doesn't seem to make sense. So tried gcc8 instead of gcc9 and am seeing the same behavior!

```ShellSession
[02:11:21]-[~/cloned/NixOS/nixpkgs]─[manny@nixc3small]> 
git checkout 0b8312660aaa34cc87bdf5e3776bcaf4c5ba3c59
HEAD is now at 0b8312660aa gcc10: fix building darwin->linux cross compiler
                                                                                                                                                                                      
[02:11:37]-[~/cloned/NixOS/nixpkgs]─[manny@nixc3small]> 
nix-shell -I nixpkgs=. -p gcc8 --run 'gcc -v|& grep version'
gcc version 9.3.0 (GCC) 
```
