From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zstd: Add pzstd to compiled binaries
Date: Sat, 10 Jul 2021 14:59:08 +0000
Message-ID: <128824.c877651252@nixpkgs.nixlore.dev>
In-Reply-To: <128824@nixpkgs.nixlore.dev>
References: <128824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128824#issuecomment-877651252
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer like this?

```
qemu-aarch64 ./result-bin/bin/zstdcat --version
1.5.0
```

Or this? 
```
nix-build -A pkgsCross.aarch64-multiplatform.zstd --arg config '{ contentAddressedByDefault = true; }'
...snip...
/nix/store/linwzbq45sx47dggw6ydckaxyy0zswgs-zstd-aarch64-unknown-linux-gnu-1.5.0-bin
```


Note that the content addressed part is not required, 

I'm just doing that because I have continuous builds on hydra doing that, hopefully reducing the amount of rebuilds significantly (otherwise I think running hydra on staging wouldn't work well).
