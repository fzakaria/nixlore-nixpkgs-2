From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python sysconfig gets confused with various pythons on shell, breaking some installs
Date: Fri, 08 Apr 2022 07:24:35 +0000
Message-ID: <167695.c1092538285@nixpkgs.nixlore.dev>
In-Reply-To: <167695@nixpkgs.nixlore.dev>
References: <167695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/167695#issuecomment-1092538285
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh well, I was just simplifying the test case. In reality I just want to use some apps that are packaged for python 3.9, but I want a python 3.8 interpreter on the shell.
```sh
> nix-shell -p python38 -p pre-commit

[nix-shell:~/prodevel]$ which python3.8
/nix/store/5nxnvmc8lnnwyf3x748c34x76hprrbf6-python3-3.8.13/bin/python3.8

[nix-shell:~/prodevel]$ which python3.9
/nix/store/hb1lzaisgx2m9n29hqhh6yp6hasplq1v-python3-3.9.10/bin/python3.9

[nix-shell:~/prodevel]$ which pre-commit
/nix/store/0a5v27nm781910xx6lnza1lqfk3f00c3-python3.9-pre-commit-2.17.0/bin/pre-commit

[nix-shell:~/prodevel]$ which python
/nix/store/5nxnvmc8lnnwyf3x748c34x76hprrbf6-python3-3.8.13/bin/python

[nix-shell:~/prodevel]$ python -V
Python 3.8.13

[nix-shell:~/prodevel]$ python -c 'import sysconfig; print(sysconfig.get_config_var("SOABI"))'
cpython-39-x86_64-linux-gnu
```
I don't know why `nix-shell` puts `python3.9` into my `$PATH`. I only asked for `pre-commit`, not for `python3.9`. Then this pollution happens.

Unsurprisingly, the same happens with this `shell.nix`:
```nix
{pkgs ? import <nixpkgs> {}}:
pkgs.mkShell {
  packages = [pkgs.python38 pkgs.pre-commit];
}
```
