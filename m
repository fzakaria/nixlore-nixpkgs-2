From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `SDL_mixer` runtime closure pulls in `-dev` packages into games closures
Date: Sun, 18 Sep 2022 10:03:31 +0000
Message-ID: <191770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191770
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Normally I would expect games like `fheroes2` or `flare` not to contain `-dev` packages in their runtime closures. But there are a few:

```
$ nix path-info -r $(nix-build -A fheroes2) |& fgrep dev
/nix/store/gd8xbg6y246ri68pz4qkwdczydwm6liq-openssl-3.0.5-dev
/nix/store/mdyqkqmxd2vb6cjrcyijyw4xk0077rcl-libopus-1.3.1-dev
/nix/store/znq2v8swihq83xdlcsf76mlkgbfdniqf-libogg-1.3.5-dev
/nix/store/a9lxv170g1drg7p9mkp4ai4walb140vy-libvorbis-1.3.7-dev
/nix/store/wgns1i6ds1alvqmm5wws6cr02hqg76g5-libxcb-1.14-dev
/nix/store/npg5fczfkaq9mifp8kcv2rrvxj64wcj9-libX11-1.7.2-dev
/nix/store/8k4nms0vmghmyyys2crahw3hasq0y63d-libglvnd-1.5.0-dev
/nix/store/vl9lrrq65hhc9wl538ivccwk64hf4k7k-libGL-1.5.0-dev
/nix/store/x96lmya2x8wg2fsimw5x57hckvz7zrd4-SDL2-2.0.22-dev
/nix/store/zfzav1qv6ifaa123qcbhd36r9867vczm-flac-1.3.4-dev

$ nix path-info -r $(nix-build -A flare) |& fgrep dev
/nix/store/gd8xbg6y246ri68pz4qkwdczydwm6liq-openssl-3.0.5-dev
/nix/store/mdyqkqmxd2vb6cjrcyijyw4xk0077rcl-libopus-1.3.1-dev
/nix/store/znq2v8swihq83xdlcsf76mlkgbfdniqf-libogg-1.3.5-dev
/nix/store/a9lxv170g1drg7p9mkp4ai4walb140vy-libvorbis-1.3.7-dev
/nix/store/wgns1i6ds1alvqmm5wws6cr02hqg76g5-libxcb-1.14-dev
/nix/store/npg5fczfkaq9mifp8kcv2rrvxj64wcj9-libX11-1.7.2-dev
/nix/store/8k4nms0vmghmyyys2crahw3hasq0y63d-libglvnd-1.5.0-dev
/nix/store/vl9lrrq65hhc9wl538ivccwk64hf4k7k-libGL-1.5.0-dev
/nix/store/x96lmya2x8wg2fsimw5x57hckvz7zrd4-SDL2-2.0.22-dev
/nix/store/zfzav1qv6ifaa123qcbhd36r9867vczm-flac-1.3.4-dev
```

I think it's a matter of adding `dev` output to a few multimedia packages.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191770
