From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brscan5: 1.2.6-0 -> 1.2.7-0
Date: Tue, 14 Dec 2021 02:13:38 +0000
Message-ID: <149497.c993090099@nixpkgs.nixlore.dev>
In-Reply-To: <149497@nixpkgs.nixlore.dev>
References: <149497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149497#issuecomment-993090099
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was however able, using a pure shell to manually use the cfg utility to create the cfg file with some `NIX_REDIRECT`:

```bash
$ nix-shell --pure -I nixpkgs=../nixpkgs_latest/ -p brscan5
$ mkdir ~/dev/my-brscan5-testdir && cd ~/dev/my-brscan5-testdir
$ rm -f brsanenetdevice.cfg
$ NIX_REDIRECTS="/etc/opt/brother/scanner/brscan5//brsanenetdevice.cfg=$PWD/brsanenetdevice.cfg:/etc/opt/brother/scanner/brscan5/=/home/rgauthier/dev/nixpkgs_latest/result/etc/opt/brother/scanner/brscan5/" brsaneconfig5 -a name="livingRoom" model="MFC-7895DW" nodename="BRW0080927AFBCE"
$ cat ./brsanenetdevice.cfg 
DEVICE=livingRoom , "MFC-7895DW" , Unknown , NODENAME=BRW0080927AFBCE 
```

So, there might be something wrong with `nixos/modules/services/hardware/sane_extra_backends/brscan5_etc_files.nix`.
