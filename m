From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.6-0 -> 1.2.7-0
Date: Tue, 14 Dec 2021 02:48:19 +0000
Message-ID: <149497.c993104917@nixpkgs.nixlore.dev>
In-Reply-To: <149497@nixpkgs.nixlore.dev>
References: <149497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149497#issuecomment-993104917
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~The issue is actually because the `brscan5` package exposes the same `etc` files (including an empty cfg) which conflict with the `brscan5_etc_files.nix` package's `etc` files (in particular, the valid configuration file)~~:

```bat
$ nix-build -I nixpkgs=../nixpkgs_latest/ ../nixpkgs_latest/ -A brscan5 --out-link ./result-pkg

$ cat ./result-pkg/etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg 


$ cat ./result-etc/etc/opt/brother/scanner/brscan5/brsanenetdevice.cfg 
DEVICE=a , "ADS-1200" , 0x4f9:0x459 , NODENAME=BRW0080927AFBCE 
```

~~The `brscan5`  should **not** expose anything under `etc`. `brscan5_etc_files.nix` is responsible for doing this.~~

**UPDATE**:  It would appear that the issue I have might be related to the way I attempt to import the module `nixos/modules/services/hardware/sane_extra_backends/brscan5.nix` directly from one of my configuration's module. So please disregard this latest comment. Apparently, if I really wanted to test this, I should resort to cherry-picking the stuff on my 21.05 branch.
