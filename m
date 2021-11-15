From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between nbclient and jupyter_client
Date: Mon, 15 Nov 2021 12:58:28 +0000
Message-ID: <145968.c968885033@nixpkgs.nixlore.dev>
In-Reply-To: <145968@nixpkgs.nixlore.dev>
References: <145968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145968#issuecomment-968885033
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that you are supplying nixos-unstable to `nix-shell`? I can also reproduce with nix-shell:
```
$ cat shell.nix 
let
  pkgs = import <nixpkgs> { };
in
(pkgs.python3.withPackages (p: [
  p.jupyter
])).env

$ nix-shell -I nixpkgs=~/nixpkgs
this derivation will be built:
  /nix/store/brzir6z11878anl5ph376dxf67kb5ynd-python3-3.9.6-env.drv
building '/nix/store/brzir6z11878anl5ph376dxf67kb5ynd-python3-3.9.6-env.drv'...
error: collision between `/nix/store/mbb2gp3xrg3ajfmkdd4jbnfjafgv227i-python3.9-nbclient-0.5.8/bin/jupyter-run' and `/nix/store/7cdci6lpmgh3x7407xrxy2bnabjd9sdp-python3.9-jupyter_client-7.0.6/bin/jupyter-run'
error: builder for '/nix/store/brzir6z11878anl5ph376dxf67kb5ynd-python3-3.9.6-env.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/mbb2gp3xrg3ajfmkdd4jbnfjafgv227i-python3.9-nbclient-0.5.8/bin/jupyter-run' and `/nix/store/7cdci6lpmgh3x7407xrxy2bnabjd9sdp-python3.9-jupyter_client-7.0.6/bin/jupyter-run'
       For full logs, run 'nix log /nix/store/brzir6z11878anl5ph376dxf67kb5ynd-python3-3.9.6-env.drv'.
```
