From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers: Allow string paths
Date: Mon, 28 Jun 2021 20:41:21 +0000
Message-ID: <128097.c870026263@nixpkgs.nixlore.dev>
In-Reply-To: <128097@nixpkgs.nixlore.dev>
References: <128097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128097#issuecomment-870026263
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke pleroma:

```
$ nix-build nixos/tests/pleroma.nix
these derivations will be built:
  /nix/store/sar6ggdmwc7sfj7xmlj1j2lhv07rkkqr-pleromaStartPre.drv
  /nix/store/sx03vrj5ghwnb095i2icg2blq6prkv91-unit-pleroma.service.drv
  /nix/store/8clmk4xakfx5zk28lgbm9gdcqxb4pjka-system-units.drv
  /nix/store/cs1l3zn5bmy17q2w1yzarkc0a1b6jrcw-etc.drv
  /nix/store/7p7s9arbjc73y1s4nzjq85nf45wfsk15-nixos-system-pleroma-21.11pre-git.drv
  /nix/store/v2wk22qgds52dgk7iv0fgr775mjvpnzg-closure-info.drv
  /nix/store/rqn68617b135k4vjbx41v0v9bb16a91p-run-nixos-vm.drv
  /nix/store/jn3dbnk3d2skiqm5c03hy7rn06rsqvsj-nixos-vm.drv
  /nix/store/n33i6ypbkwps88rkh82fhlsx52lhqq5l-nixos-test-driver-pleroma.drv
  /nix/store/00y3mx2j1y77750sw1r9angqcbvr7cn1-vm-test-run-pleroma.drv
building '/nix/store/sar6ggdmwc7sfj7xmlj1j2lhv07rkkqr-pleromaStartPre.drv'...
cat: '/nix/store/m2h64phg07rhzzcla0dl31qwb6qzfvvb-pleroma-2.3.50/bin/pleroma_ctl migrate': No such file or directory
builder for '/nix/store/sar6ggdmwc7sfj7xmlj1j2lhv07rkkqr-pleromaStartPre.drv' failed with exit code 1
cannot build derivation '/nix/store/sx03vrj5ghwnb095i2icg2blq6prkv91-unit-pleroma.service.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8clmk4xakfx5zk28lgbm9gdcqxb4pjka-system-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cs1l3zn5bmy17q2w1yzarkc0a1b6jrcw-etc.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7p7s9arbjc73y1s4nzjq85nf45wfsk15-nixos-system-pleroma-21.11pre-git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jn3dbnk3d2skiqm5c03hy7rn06rsqvsj-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n33i6ypbkwps88rkh82fhlsx52lhqq5l-nixos-test-driver-pleroma.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/00y3mx2j1y77750sw1r9angqcbvr7cn1-vm-test-run-pleroma.drv': 1 dependencies couldn't be built
error: build of '/nix/store/00y3mx2j1y77750sw1r9angqcbvr7cn1-vm-test-run-pleroma.drv' failed

$
