From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beamPackages.hex: 0.21.2 -> 1.0.1
Date: Wed, 15 Dec 2021 14:58:03 +0000
Message-ID: <150807.c994873383@nixpkgs.nixlore.dev>
In-Reply-To: <150807@nixpkgs.nixlore.dev>
References: <150807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150807#issuecomment-994873383
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks. I know this trick / hack. In this case where I'm not able to build because rebuilding the world of 420 derivations take too long - that doesn't work out.

In this case another option is `nix-prefetch-git` and `nix-prefetch-github` tools. You can also manually build the archive URL from GitHub and use `nix-prefetch-url`, like so:

```
# --unpack is used if you need to hash after decompression
# This is generally the case, not always though
$ nix-prefetch-url --unpack https://github.com/nixos/nixpkgs/archive/efee454783c5c14ae78687439077c1d3f0544d97.tar.gz
path is '/nix/store/xgzxvszjd9h2125a3m2qsljr1iwfad1z-efee454783c5c14ae78687439077c1d3f0544d97.tar.gz'
1qk4g8rav2mkbd6y2zr1pi3pxs4rwlkpr8xk51m0p26khprxvjaf
```

Still, `nix-update`, in the cases where it works, it is easier.
