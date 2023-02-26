From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: bootstrap-files for third (and final) mips ABI: n32
Date: Sun, 26 Feb 2023 18:16:17 +0000
Message-ID: <188334.c1445425412@nixpkgs.nixlore.dev>
In-Reply-To: <188334@nixpkgs.nixlore.dev>
References: <188334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188334#issuecomment-1445425412
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, they should be there!

```
❯ aws s3 ls --recursive s3://nixpkgs-tarballs/stdenv-linux/mips64el-n32/97d9c84e1df4397b43ecb39359f1bd003cd44585
2023-02-26 13:08:36   16338804 stdenv-linux/mips64el-n32/97d9c84e1df4397b43ecb39359f1bd003cd44585/bootstrap-tools.tar.xz
2023-02-26 13:08:36     246080 stdenv-linux/mips64el-n32/97d9c84e1df4397b43ecb39359f1bd003cd44585/busybox
```

Hashes are correct:

```
❯ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv-linux/mips64el-n32/97d9c84e1df4397b43ecb39359f1bd003cd44585 ./
download: s3://nixpkgs-tarballs/stdenv-linux/mips64el-n32/97d9c84e1df4397b43ecb39359f1bd003cd44585/busybox to ./busybox
download: s3://nixpkgs-tarballs/stdenv-linux/mips64el-n32/97d9c84e1df4397b43ecb39359f1bd003cd44585/bootstrap-tools.tar.xz to ./bootstrap-tools.tar.xz

❯ sha256sum /nix/store/rjgybpnf3yiqyhvl2n2lx31jf800fii2-stdenv-bootstrap-tools-mips64el-unknown-linux-gnuabin32/on-server/*
2d6ae937ab2edb2355bab5328593f7e0e899cb3821ecc7cdd777c821ba2ef0a2  /nix/store/rjgybpnf3yiqyhvl2n2lx31jf800fii2-stdenv-bootstrap-tools-mips64el-unknown-linux-gnuabin32/on-server/bootstrap-tools.tar.xz
01633f71135cb9ab1b5ce3ebb67e80cbf288739729bffc1350c1552f6f8df34b  /nix/store/rjgybpnf3yiqyhvl2n2lx31jf800fii2-stdenv-bootstrap-tools-mips64el-unknown-linux-gnuabin32/on-server/busybox

❯ sha256sum bootstrap-tools.tar.xz busybox 
2d6ae937ab2edb2355bab5328593f7e0e899cb3821ecc7cdd777c821ba2ef0a2  bootstrap-tools.tar.xz
01633f71135cb9ab1b5ce3ebb67e80cbf288739729bffc1350c1552f6f8df34b  busybox
```

Update the PR with the correct URL and this should be good to go :)
