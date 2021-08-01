From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: evaluation error blocking nixos-unstable
Date: Sun, 01 Aug 2021 18:58:33 +0000
Message-ID: <132328.c890569201@nixpkgs.nixlore.dev>
In-Reply-To: <132328@nixpkgs.nixlore.dev>
References: <132328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132328#issuecomment-890569201
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracked it down using

`git bisect run env HYDRA_CONFIG=/home/lukegb/hydra.conf /nix/store/9j98yw8hjyd86pkdi25radxbbz2im7g9-hydra-0.1.19700101.4e94551/bin/hydra-eval-jobs --gc-roots-dir /home/lukegb/gcroots ./nixos/release-combined.nix -I nixpkgs=/home/lukegb/nixpkgs --arg stableBranch false`
```
...
error: [json.exception.type_error.302] type must be string, but is null
a6700d75f38cda83367a8af84651a2a72ce0f3ef is the first bad commit
commit a6700d75f38cda83367a8af84651a2a72ce0f3ef
Author: lassulus <lassulus@lassul.us>
Date:   Sat Jul 24 09:33:10 2021 +0200

    vbox-image: add new option to set free space in image

 nixos/modules/virtualisation/virtualbox-image.nix | 8 ++++++++
 1 file changed, 8 insertions(+)
bisect run success
```
