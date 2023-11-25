From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: unstable-2023-06-07 -> unstable-2023-11-07
Date: Sat, 25 Nov 2023 09:18:07 +0000
Message-ID: <237537.c1826262293@nixpkgs.nixlore.dev>
In-Reply-To: <237537@nixpkgs.nixlore.dev>
References: <237537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237537#issuecomment-1826262293
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `error: error parsing derivation '/nix/store/87r547pjkig1s6sl2q4k1v3kncx4z2rc-nix-prefetch-git.drv': error: expected string 'D', got ''`
> 
> Can you check if that .drv file is empty?
> 
> You might need to `nix store delete` it or something, but, uh, something might be wrong with your nix store or the backing medium because a malformed .drv file should not happen

Oh fixed it, it now builds fine but I still cannot run it. It stuck while starting and one process takes up a lot of CPU power:
```
/nix/store/ljhrkmzkl7324vyckzzsf4d441l170yd-gstreamer-1.22.6/lib/../libexec/gstreamer-1.0/gst-plugin-scanner -l /nix/store/mf2ysx55psrgsi8bpxq3xj5zsn3z74cf-gjs-1.78.0/bin/gjs-console
```
``` 
gnome-keyring-daemon --start -d --components=pkcs11,secrets,ssh
./result/bin/muzika
Gjs-Console-Message: 10:22:29.540: caching soup requests at /home/onny/.cache/com.vixalien.muzika/soup-cache
Gjs-Console-Message: 10:22:29.604: storing token to secret store
Gjs-Console-Message: 10:22:29.617: caching data /home/onny/.cache/com.vixalien.muzika/cache
Gjs-Console-Message: 10:22:29.652: storing data at /home/onny/.local/share/com.vixalien.muzika/store.json
nvc0_screen_create:1075 - Error allocating PGRAPH context for M2MF: -16
``` 
maybe it's a problem with my system so I'm not sure
