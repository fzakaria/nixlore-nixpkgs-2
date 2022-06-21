From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pokete: 0.7.2 -> 0.7.3
Date: Tue, 21 Jun 2022 08:50:18 +0000
Message-ID: <178363.c1161454760@nixpkgs.nixlore.dev>
In-Reply-To: <178363@nixpkgs.nixlore.dev>
References: <178363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178363#issuecomment-1161454760
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/18bxc3mdjvkhh7w9hqkib16qjhc41204-source.drv':
         specified: sha256-ATCOUw2fmDNwynuEAYa7AqHO/p2exb6C3Az63WcjcOs=
            got:    sha256-sP6fI3F/dQHei1ZJU6gChKxft9fGpTct4EyU3OdBtr4=
```
Looks like a ninja force-push happened
```
$ diff -r /nix/store/p17sqkrc2hc9vkgmv02w2c6isq7zv6a3-source /nix/store/r6rd77dljb9ymyrmqd076svw8gvfha0d-source
diff -r /nix/store/p17sqkrc2hc9vkgmv02w2c6isq7zv6a3-source/assets/pokete.metainfo.xml /nix/store/r6rd77dljb9ymyrmqd076svw8gvfha0d-source/assets/pokete.metainfo.xml
28c28
<   <launchable type="desktop-id">com.github.lxgr_linux.pokete</launchable>
---
>   <launchable type="desktop-id">com.github.lxgr_linux.pokete.desktop</launchable>
```
I updated the hash
