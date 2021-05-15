From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bionic: use fetchzip for everything
Date: Sat, 15 May 2021 00:20:42 +0000
Message-ID: <123010.c841569296@nixpkgs.nixlore.dev>
In-Reply-To: <123010@nixpkgs.nixlore.dev>
References: <123010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123010#issuecomment-841569296
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I saw this was build by ofborg previously, but for some reason the download doesn't work for me:
```
# cat test.nix
with import <nixpkgs> { };
[
  (
    fetchzip {
      url = "https://android.googlesource.com/kernel/common/+archive/48ffcbf0b9e7f0280bfb8c32c68da0aaf0fdfef6.tar.gz";
      sha256 = "1y7cmlmcr5vdqydd9n785s139yc4aylc3zhqa59xsylmkaf5habk";
      stripRoot = false;
    }
  )
  (
    fetchzip {
      url = "https://android.googlesource.com/platform/bionic/+archive/00e8ce1142d8823b0d2fc8a98b40119b0f1f02cd.tar.gz";
      sha256 = "10z5mp4w0acvjvgxv7wlqa7m70hcyarmjdlfxbd9rwzf4mrsr8d1";
      stripRoot = false;
    }
  )
]
# nix build -f test.nix -L
source> trying https://android.googlesource.com/platform/bionic/+archive/00e8ce1142d8823b0d2fc8a98b40119b0f1f02cd.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100 6018k    0 6018k    0     0  2509k      0 --:--:--  0:00:02 --:--:-- 2509k
source> unpacking source archive /private/tmp/nix-build-source.drv-0/00e8ce1142d8823b0d2fc8a98b40119b0f1f02cd.tar.gz
error: --- Error --------------------------------------------------------------------------------------------------------------------------- nix
hash mismatch in fixed-output derivation '/nix/store/ka54372nq9qjlz2qa78rlc9qcvfzr926-source.drv':
  specified: sha256-oaGscyXu85za6o42WbPyDIJTj8KUn93flpspwMmt5YM=
     got:    sha256-x17xkM9TfbJdFyUT5E3lpDpumSiJCu+oe2bimm9A1KU=
source> trying https://android.googlesource.com/kernel/common/+archive/48ffcbf0b9e7f0280bfb8c32c68da0aaf0fdfef6.tar.gz
source>   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
source>                                  Dload  Upload   Total   Spent    Left  Speed
source> 100  166M    0  166M    0     0  2471k      0 --:--:--  0:01:09 --:--:-- 2538k
source> unpacking source archive /private/tmp/nix-build-source.drv-0/48ffcbf0b9e7f0280bfb8c32c68da0aaf0fdfef6.tar.gz
warning: --- Large path -------------------------------------------------------------------------------------------------------------------- nix
dumping very large path (> 256 MiB); this may run out of memory
error: --- Error --------------------------------------------------------------------------------------------------------------------------- nix
hash mismatch in fixed-output derivation '/nix/store/m56dqkiv0lfxcd8n4y07qww8b9fkb0ss-source.drv':
  specified: sha256-cylYnJqVet1TURj+wahXhPk0gi7o2NSax22XzCqt7Pg=
     got:    sha256-fY1PDi494RES+shh25KvyJ/yD8V70kQsF+zRh4MtD3k=
# nix hash to-base32 sha256-oaGscyXu85za6o42WbPyDIJTj8KUn93flpspwMmt5YM=
10z5mp4w0acvjvgxv7wlqa7m70hcyarmjdlfxbd9rwzf4mrsr8d1
# nix hash to-base32 sha256-cylYnJqVet1TURj+wahXhPk0gi7o2NSax22XzCqt7Pg=
1y7cmlmcr5vdqydd9n785s139yc4aylc3zhqa59xsylmkaf5habk
```
