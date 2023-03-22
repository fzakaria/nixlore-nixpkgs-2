From: "junjihashimoto" <junjihashimoto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.torch-bin: 1.13.1 -> 2.0.0
Date: Wed, 22 Mar 2023 17:51:57 +0000
Message-ID: <221652.c1480013796@nixpkgs.nixlore.dev>
In-Reply-To: <221652@nixpkgs.nixlore.dev>
References: <221652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221652#issuecomment-1480013796
X-GitHub-Login: junjihashimoto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@katanallama 
In my case, libtriton.so is linked to /nix/store/wvm2hvqdbbsp1f11463mrw8nyv678ipm-gcc-12.2.0-lib/lib/libstdc++.so.6 .
![image](https://user-images.githubusercontent.com/2469618/226993497-82da515b-d3fe-4e9a-a1b9-26d91c0e426b.png)

I created the environment as follows. 
```
nix-shell -p python3 'let pkgs=import ./default.nix {}; in pkgs.python3.withPackages (p: [p.torchvision-bin p.torch-bin])'
```
Why is it linked to a different file?
