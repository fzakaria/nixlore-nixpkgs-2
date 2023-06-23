From: "jdagilliland" <jdagilliland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.python-lz4` build failure on x86_64-linux as of `58227ccc`
Date: Fri, 23 Jun 2023 03:28:08 +0000
Message-ID: <219147.c1603634504@nixpkgs.nixlore.dev>
In-Reply-To: <219147@nixpkgs.nixlore.dev>
References: <219147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219147#issuecomment-1603634504
X-GitHub-Login: jdagilliland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's come back up again for me, even when using the flake formulation:
```
$ nix build 'github:nixos/nixpkgs?rev=58227cccc64185d0d91541f958252efd2b2dff06#python39Packages.python-lz4'

error: builder for '/nix/store/449bsirmzn8m300wjbh8mws1mcsbzbx8-python3.9-python-lz4-4.3.2.drv' failed with exit code 137;
       last 10 log lines:
       > ........................................................................ [ 24%]
       > ........................................................................ [ 24%]
       > ........................................................................ [ 24%]
       > ........................................................................ [ 25%]
       > ........................................................................ [ 25%]
       > ........................................................................ [ 25%]
       > ............................                                             [ 25%]
       > tests/block/test_block_1.py ..............                               [ 25%]
       > tests/block/test_block_2.py /nix/store/nbx1n6hg55c4kkby4m6c1inq07pn64w7-pytest-check-hook/nix-support/setup-hook: line 53:   250 Killed                  /nix/store/q7p4wzpw5wfgdwd1a82w4q45clgvisiw-python3-3.9.16/bin/python3.9 -m pytest
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
```
```
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 22.11 (Raccoon), 22.11.1895.ab1254087f4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(jdag): `"nixos-22.11, nixpkgs"`
 - nixpkgs: `/home/jdag/.nix-defexpr/channels/nixpkgs`
```
Also still breaks when using classic non-flake formulation:
```
$ git checkout 58227cc                                                                                    
Updating files: 100% (15302/15302), done.
Note: switching to '58227cc'.              
                                                    
You are in 'detached HEAD' state. You can look around, make experimental
changes and commit them, and you can discard any commits you make in this
state without impacting any branches by switching back to a branch.
                                                                                                         
If you want to create a new branch to retain commits you create, you may                                 
do so (now or later) by using -c with the switch command. Example:                                       
                                                                                                         
  git switch -c <new-branch-name>                                                                        
                                                                                                         
Or undo this operation with:                                                                             
                                                                                                         
  git switch -        
                                                    
Turn off this advice by setting config variable advice.detachedHead to false
                                                                                                         
HEAD is now at 58227cccc64 Merge pull request #219094 from r-ryantm/auto-update/lagrange-tui
$ nix-build -A python39Packages.python-lz4                                                                                                                                                                     this derivation will be built:                                                                                                                                                                                       /nix/store/449bsirmzn8m300wjbh8mws1mcsbzbx8-python3.9-python-lz4-4.3.2.drv                                                                                                                                       building '/nix/store/449bsirmzn8m300wjbh8mws1mcsbzbx8-python3.9-python-lz4-4.3.2.drv'...                                                                                                                           
...
...
...
............................                                             [ 25%]
tests/block/test_block_1.py ..............                               [ 25%]
tests/block/test_block_2.py /nix/store/nbx1n6hg55c4kkby4m6c1inq07pn64w7-pytest-check-hook/nix-support/setup-hook: line 53:   250 Killed                  /nix/store/q7p4wzpw5wfgdwd1a82w4q45clgvisiw-python3-3.9.16/bin/python3.9 -m pytest
/nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
error: builder for '/nix/store/449bsirmzn8m300wjbh8mws1mcsbzbx8-python3.9-python-lz4-4.3.2.drv' failed with exit code 137;
       last 10 log lines:
       > ........................................................................ [ 24%]
       > ........................................................................ [ 24%]
       > ........................................................................ [ 24%]
       > ........................................................................ [ 25%]
       > ........................................................................ [ 25%]
       > ........................................................................ [ 25%]
       > ............................                                             [ 25%]
       > tests/block/test_block_1.py ..............                               [ 25%]
       > tests/block/test_block_2.py /nix/store/nbx1n6hg55c4kkby4m6c1inq07pn64w7-pytest-check-hook/nix-support/setup-hook: line 53:   250 Killed                  /nix/store/q7p4wzpw5wfgdwd1a82w4q45clgvisiw-python3-3.9.16/bin/python3.9 -m pytest
       > /nix/store/c3f4jdwzn8fm9lp72m91ffw524bakp6v-stdenv-linux/setup: line 1593: pop_var_context: head of shell_variables not a function context
       For full logs, run 'nix log /nix/store/449bsirmzn8m300wjbh8mws1mcsbzbx8-python3.9-python-lz4-4.3.2.drv'.
```
