From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/stdenv/linux: add mips64el bootstrap-files
Date: Sat, 16 Jul 2022 06:01:04 +0000
Message-ID: <180223.c1186097307@nixpkgs.nixlore.dev>
In-Reply-To: <180223@nixpkgs.nixlore.dev>
References: <180223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180223#issuecomment-1186097307
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should be up :)

```console
$ aws s3 cp --recursive --acl public-read /nix/store/aw3dmsrh22831l83vi3q9apg9qi3x8ms-stdenv-bootstrap-tools-mips64el-unknown-linux-gnuabi64/on-server/ s3://nixpkgs-tarballs/stdenv-linux/mips64el/ef3fe254f3c59455386bc92fe84164f9679b92b1/
upload: ../../../../nix/store/aw3dmsrh22831l83vi3q9apg9qi3x8ms-stdenv-bootstrap-tools-mips64el-unknown-linux-gnuabi64/on-server/busybox to s3://nixpkgs-tarballs/stdenv-linux/mips64el/ef3fe254f3c59455386bc92fe84164f9679b92b1/busybox
upload: ../../../../nix/store/aw3dmsrh22831l83vi3q9apg9qi3x8ms-stdenv-bootstrap-tools-mips64el-unknown-linux-gnuabi64/on-server/bootstrap-tools.tar.xz to s3://nixpkgs-tarballs/stdenv-linux/mips64el/ef3fe254f3c59455386bc92fe84164f9679b92b1/bootstrap-tools.tar.xz

$ aws s3 ls --recursive s3://nixpkgs-tarballs/stdenv-linux/mips64el/
2022-07-16 01:57:13   21346844 stdenv-linux/mips64el/ef3fe254f3c59455386bc92fe84164f9679b92b1/bootstrap-tools.tar.xz
2022-07-16 01:57:13     256648 stdenv-linux/mips64el/ef3fe254f3c59455386bc92fe84164f9679b92b1/busybox

$ aws s3 cp --recursive s3://nixpkgs-tarballs/stdenv-linux/mips64el/ ./                                            
download: s3://nixpkgs-tarballs/stdenv-linux/mips64el/ef3fe254f3c59455386bc92fe84164f9679b92b1/busybox to ef3fe254f3c59455386bc92fe84164f9679b92b1/busybox
download: s3://nixpkgs-tarballs/stdenv-linux/mips64el/ef3fe254f3c59455386bc92fe84164f9679b92b1/bootstrap-tools.tar.xz to ef3fe254f3c59455386bc92fe84164f9679b92b1/bootstrap-tools.tar.xz

$ sha256sum ef3fe254f3c59455386bc92fe84164f9679b92b1/*
b53823797a5dd988277cfe09bd1b8ed1b5ddda3f06ab305c779ec9237c07f71d  ef3fe254f3c59455386bc92fe84164f9679b92b1/bootstrap-tools.tar.xz
598e05abb69b2c1a0db46585cd2131212077c0937ce2a665daf3811f059ae767  ef3fe254f3c59455386bc92fe84164f9679b92b1/busybox
```
