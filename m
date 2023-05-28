From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libad9361: 0.2 -> 0.3
Date: Sun, 28 May 2023 06:12:44 +0000
Message-ID: <234550.c1565921496@nixpkgs.nixlore.dev>
In-Reply-To: <234550@nixpkgs.nixlore.dev>
References: <234550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234550#issuecomment-1565921496
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 234550` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- gnuradioPackages.osmosdr
- gnuradioPackages.osmosdr.dev

  4 packages built:

- gnuradio
- gnuradioMinimal (gnuradio3_9Minimal)
- gnuradioPackages.gnuradio
- libad9361

`gnuradioPackages.osmosdr` broken on [x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/trunk/gnuradioPackages.osmosdr.x86_64-darwin):
```
/tmp/nix-build-gr-osmosdr-0.2.4.drv-0/gr-osmosdr/lib/hackrf/hackrf_sink_c.cc:302:9: error: ISO C++17 does not allow 'register' storage class specifier [-Wregister]
  const register __m128 mulme = _mm_set_ps( 127.0f, 127.0f, 127.0f, 127.0f );
        ^~~~~~~~~
```
