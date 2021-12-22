From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: bootstrap riscv64 (Step 2)
Date: Wed, 22 Dec 2021 22:50:55 +0000
Message-ID: <147942.c999926256@nixpkgs.nixlore.dev>
In-Reply-To: <147942@nixpkgs.nixlore.dev>
References: <147942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147942#issuecomment-999926256
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alright, I've recovered the knowledge.
> 
> I need:
> 
> 1. The commit hash that was used to generate the bootstrap tools
> 
> 2. The store path of the bootstrap tools
> 
> 3. The `sha256sum` of all the `on-server` components:
>
> (I use this last bit to double check that the intended thing is being uploaded)

1. 9bd3cf0063b80428bd85a286205adab4b6ffcbd6 (merge commit of step 1, #115406)
2. `/nix/store/9qk7md1d9qjan0c4dzs201ic3v9yj08v-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu` (https://hydra.nixos.org/build/159891438)
3. Only two files need uploading.
```
> sha256sum /nix/store/9qk7md1d9qjan0c4dzs201ic3v9yj08v-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/*
5466b19288e980125fc62ebb864d09908ffe0bc50cebe52cfee89acff14d5b9f  /nix/store/9qk7md1d9qjan0c4dzs201ic3v9yj08v-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/bootstrap-tools.tar.xz
cdbd841abd2364270c5abb5b2e35154760d7ff47d9ac0878dd1b83ace9c575c7  /nix/store/9qk7md1d9qjan0c4dzs201ic3v9yj08v-stdenv-bootstrap-tools-riscv64-unknown-linux-gnu/on-server/busybox
```

Notes:
1. Due to later changes of nixpkgs, bootstrap tools are rebuilt several times. Here I choose the earliest, usable, and well-tested one, which is also the one written in this PR description.
2. Remind that `sha256sum` of `busybox` is not the same as the NAR hash in this PR diff. They are both correct.
