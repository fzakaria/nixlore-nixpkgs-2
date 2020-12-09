From: "vlaci" <vlaci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] IPMIView: 2.17.0 -> 2.18.0
Date: Wed, 09 Dec 2020 09:18:30 +0000
Message-ID: <106428.r547963058@nixpkgs.nixlore.dev>
In-Reply-To: <106428@nixpkgs.nixlore.dev>
References: <106428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106428#pullrequestreview-547963058
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The package still doesn't build for me because the hash is not correct and the patchelf issue needs to be resolved. See my comments in https://github.com/NixOS/nixpkgs/pull/106164. It's okay if you don't know how to fix the libIKVM patching issue by yourself, I can help you if you'd like.

You can try building the derivation yourself via issueing the following command in the root of your nixpkgs git checkout:
```terminal
$ nix-build . -A ipmiview
these derivations will be built:
  /nix/store/lig12cvpbjmm74h4nkid9brhk2fq7bgx-IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64.tar.gz.drv
  /nix/store/wffdmz8m03552z4625f0r0xk04hq7s3h-IPMIView-2.18.0.drv
these paths will be fetched (0.00 MiB download, 0.01 MiB unpacked):
  /nix/store/1l18i82158dndfx7mdg6wxqjb476lfqg-mirrors-list
copying path '/nix/store/1l18i82158dndfx7mdg6wxqjb476lfqg-mirrors-list' from 'https://cache.nixos.org'...
building '/nix/store/lig12cvpbjmm74h4nkid9brhk2fq7bgx-IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64.tar.gz.drv'...

trying https://www.supermicro.com/wftp/utility/IPMIView/Linux/IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  103M  100  103M    0     0  9475k      0  0:00:11  0:00:11 --:--:-- 11.0M
hash mismatch in fixed-output derivation '/nix/store/4mx1wp32ijww8w33znjxnvrv33wr1kz9-IPMIView_2.18.0_build.201007_bundleJRE_Linux_x64.tar.gz':
  wanted: sha256:14cl9jhp2wvv5dgv4akkp75nqjz21f6j9pi6743s3rp298rpj095
  got:    sha256:10cv63yhh81gjxahsg4y3zp4mjivc217m4z1vcpwvvnds46c65h8
cannot build derivation '/nix/store/wffdmz8m03552z4625f0r0xk04hq7s3h-IPMIView-2.18.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wffdmz8m03552z4625f0r0xk04hq7s3h-IPMIView-2.18.0.drv' failed
```
