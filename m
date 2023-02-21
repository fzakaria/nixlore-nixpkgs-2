From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Tue, 21 Feb 2023 08:47:07 +0000
Message-ID: <200788.c1438069262@nixpkgs.nixlore.dev>
In-Reply-To: <200788@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#issuecomment-1438069262
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be working? Did they change the git tag or something 🤨 

```
$ nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs/archive/2ccbaee72e6f8ef7c9ef6cd8f1faf298ba0bbac1.tar.gz -p turbo
these 5 derivations will be built:
  /nix/store/bq1akrsvhcmpnzlzmnigzcv3vg07scpg-source.drv
  /nix/store/mk6bpg9yvxdxfnpddpg3wp86lpjiz8z8-go-turbo-1.7.0-go-modules.drv
  /nix/store/4244pq2p8n393sa75nxvw8m3qca43c3g-go-turbo-1.7.0.drv
  /nix/store/50kfg3xmdcv06mlc6m41cd5fd8lv3mws-turbo-1.7.0-vendor.tar.gz.drv
  /nix/store/smw0pfy3vy22s9j6ypmmmr0b65wsfhdn-turbo-1.7.0.drv
these 3 paths will be fetched (4.29 MiB download, 16.76 MiB unpacked):
  /nix/store/8n1x03dayw7gvs8rd8d8hbx7215ac6qq-cargo-check-hook.sh
  /nix/store/cvj43037d5vaxrzrwn6z8qp5nhd9zcng-cargo-1.67.0
  /nix/store/z0q61m6bamz9amzdhg8cwasm351mgr51-cargo-build-hook.sh
copying path '/nix/store/cvj43037d5vaxrzrwn6z8qp5nhd9zcng-cargo-1.67.0' from 'https://cache.nixos.org'...
building '/nix/store/bq1akrsvhcmpnzlzmnigzcv3vg07scpg-source.drv'...

trying https://github.com/vercel/turbo/archive/v1.7.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
copying path '/nix/store/z0q61m6bamz9amzdhg8cwasm351mgr51-cargo-build-hook.sh' from 'https://cache.nixos.org'...
copying path '/nix/store/8n1x03dayw7gvs8rd8d8hbx7215ac6qq-cargo-check-hook.sh' from 'https://cache.nixos.org'...
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100 32.2M    0 32.2M    0     0  11.0M      0 --:--:--  0:00:02 --:--:-- 17.7M
unpacking source archive /build/v1.7.0.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/bq1akrsvhcmpnzlzmnigzcv3vg07scpg-source.drv':
         specified: sha256-YTuEv2S3jNV2o7HJML+P6OMazgwgRhUPnd/zaTWfDWs=
            got:    sha256-KARLBdoXaGXCcVtBFHasltrWub5Y0eI53I/Q2MTQ3xU=
error: 1 dependencies of derivation '/nix/store/smw0pfy3vy22s9j6ypmmmr0b65wsfhdn-turbo-1.7.0.drv' failed to build
```

EDIT: fixed that in https://github.com/NixOS/nixpkgs/pull/217476
