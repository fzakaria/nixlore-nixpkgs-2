From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add option to pre-compress assets
Date: Sun, 14 Sep 2025 12:38:03 +0000
Message-ID: <239198.c3289511184@nixpkgs.nixlore.dev>
In-Reply-To: <239198@nixpkgs.nixlore.dev>
References: <239198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239198#issuecomment-3289511184
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> no measurement of the timings

> so the amount of on-the-fly compression should not be high [with e.g. nginx caching]

I'm not sure what the correct way to fairly compare timings is. The pre-compressed method has by definition (almost) no overhead. On my laptop with 8 cores, compressing the whole tarball with `gzip -4` (the [default on-the-fly setting](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/compress-drv/web.nix#L132-L137)) takes about 9 seconds. Doing it single-threaded takes 40 seconds.
But the advantage of ahead-of-time compression is not primarily in timing, but *transfer size* (hence moderate (4) vs. high (best/9) compression ratios are used). An improvement of factor 2.4 is great (number in the original post). I can re-do the transfer size comparison with a recent version, but it will probably be comparable to the numbers from two years ago.

> what are the compression parameters used for on-the-fly vs. build-time compression

On-the-fly: The nextcloud nginx config in NixOS always enables [gzip compression](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/compress-drv/web.nix#L132-L137) with level 4. More broadly, `services.nginx.recommendedGzipSettings` uses [level 5](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/web-servers/nginx/default.nix#L238), `services.nginx.recommendedBrotliSettings` uses [level 5](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/web-servers/nginx/default.nix#L226) and `services.nginx.recommendedZstdSettings` uses [level 9](https://github.com/NixOS/nixpkgs/blob/nixos-25.05/nixos/modules/services/web-servers/nginx/default.nix#L247).
Pre-compressed: `compressDrvWeb` by default [uses](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/compress-drv/web.nix#L132-L137) zopfli for gzip, which produces better results than gzip best/level 9, brotli with the level 11, and zstd with level 19.

> Browsers already cache assets

Except my browser purposefully deletes caches on exit for privacy reasons. That's a me thing tho.

> that this isn't the default considering the build-time compression speeds this will make testing cycles way more annoying.

If y'all want to, we can disable it by default, no problem. However, I believe the overwhelming majority won't have any testing cycles at all while profiting from the smaller transfer sizes. A release note is a good idea anyway.

> what's the reason for doing this in nixpkgs instead of when building the upstream tarball

Good question. I didn't ask the upstream project. I reckoned this is in the working field of a distribution, tweaking and providing upstream projects as fit to the specific distribution.

> You can also easily have this in your NixOS configuration by overriding the `services.nextcloud.package` option

Correct, that's how I use it for years already. However, it _is_ more complicated because of [this](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/nextcloud.nix#L10-L12):
```nix
services.nextcloud.package = (pkgs.compressDrvWeb pkgs.nextcloud31 {}).overrideAttrs ({passthru, ...}: {
  passthru =
   passthru
    // {
      override = _: config.services.nextcloud.package;
    };
});
```

> IMO this adds complexity without much benefit

I kept the complexity to an absolute minimum. A single line of implementation code that wraps the webroot once. The package and module as a whole get more complicated, correct, but IMO in a reasonable amount.
Also, I want to remind you that at least the Gitea, Movim and Libretranslate NixOS modules successfully use pre-compressed assets.

> it could be added to the docs instead

That would be a great and useful alternative if it is ultimately not merged.
