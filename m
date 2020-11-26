From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/90] Staging next
Date: Thu, 26 Nov 2020 21:53:58 +0000
Message-ID: <104781.c734489509@nixpkgs.nixlore.dev>
In-Reply-To: <104781@nixpkgs.nixlore.dev>
References: <104781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104781#issuecomment-734489509
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed:
```
$ nix-build -E 'with import ./. { config = {}; overlays = []; }; python3.withPackages (ps: with ps; [ jaraco_functools jaraco_collections])'
these derivations will be built:
  /nix/store/f86c3fslhirg7l5wfpxszhmm5crcg86y-python3-3.8.6-env.drv
building '/nix/store/f86c3fslhirg7l5wfpxszhmm5crcg86y-python3-3.8.6-env.drv'...
created 234 symlinks in user environment
/nix/store/vpivpif8aapvr5fmaivi8m1akaam7brj-python3-3.8.6-env
[13:49:35] jon@nixos ~/projects/nixpkgs (staging-next)
$ nix-build -A azure-cli
/nix/store/qm8fsm79x5cycqs702gjch2w20r9fzik-python3.7-azure-cli-2.14.2
```
building ceph now, but it should work... takes a while since ceph has ~2000 build dependencies
```
$ nix-store -q --requisites $(nix-instantiate -A ceph) | grep drv | wc -l
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
1987
```
ceph builds as well now:
```
[15:16:34] jon@nixos ~/projects/nixpkgs (staging-next)
$ nix-build -A ceph
/nix/store/1ringwxafvswm7ppj11f4dy0hjmrrbk4-ceph-15.2.5
```
