From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: isl: make musl/bootstrap package bit-by-bit reproducible
Date: Thu, 08 Apr 2021 12:17:49 +0000
Message-ID: <106587.c815744881@nixpkgs.nixlore.dev>
In-Reply-To: <106587@nixpkgs.nixlore.dev>
References: <106587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106587#issuecomment-815744881
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now another isl that is a transitive dependency of busybox-sandbox-shell is not reproducible - not so sure anymore it has to do with musl directly:
>
> ```
> nix-build $(nix-store --query --graph `nix-instantiate '<nixpkgs>' -A busybox-sandbox-shell` | grep -e "isl-0.20.* -> " | grep gcc-9 | cut -d "\"" -f 2 | uniq) --check
> ```
When looking at the [dependencies of `busybox-sandbox-shell`](https://gist.githubusercontent.com/veehaitch/482c2bce3f349ea76551b04b25ee3e60/raw/2d0c91d0095427ba6aeebe639d6b35241c3cbbaa/c514786-busybox-sandbox-shell-derivation.json) from c5147860e23ed75ce9d40298c66b416c00be116
```shell
nix show-derivation -r 'github:nixos/nixpkgs?ref=c5147860e23ed75ce9d40298c66b416c00be116#busybox-sandbox-shell' \
  | jq 'keys' \
  | jq '.[]' \
  | grep 'isl-0.20.drv'
```
I get two `isl` dependencies:

1. `/nix/store/3yy0njks8l23lw4l4pkgdj41vgsnxh8f-isl-0.20.drv`: A dependency of `/nix/store/4f97plism3424fydpbi66i5nl68ri5ff-x86_64-unknown-linux-musl-stage-static-gcc-10.2.0.drv`
2. `/nix/store/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv`: A dependency of `/nix/store/70cx4mag2pdhriw0plrszv1i2y72narp-gcc-10.2.0.drv`

### `3yy0njks8l23lw4l4pkgdj41vgsnxh8f-isl-0.20.drv`

Reproduces just fine.

- [Hydra build log][3yy0njks8l23lw4l4pkgdj41vgsnxh8f-cache]
- [Local build log][3yy0njks8l23lw4l4pkgdj41vgsnxh8f-check] (`nix-build --check`)
- [Difference between both logs][3yy0njks8l23lw4l4pkgdj41vgsnxh8f-diffoscope]

[3yy0njks8l23lw4l4pkgdj41vgsnxh8f-cache]: https://cache.nixos.org/log/3yy0njks8l23lw4l4pkgdj41vgsnxh8f-isl-0.20.drv
[3yy0njks8l23lw4l4pkgdj41vgsnxh8f-check]: https://gist.github.com/veehaitch/482c2bce3f349ea76551b04b25ee3e60/raw/ad799b8c8a9b732ece63b3896cbb05e18769032f/3yy0njks8l23lw4l4pkgdj41vgsnxh8f-isl-0.20.drv.check.log
[3yy0njks8l23lw4l4pkgdj41vgsnxh8f-diffoscope]: https://htmlpreview.github.io/?https://gist.githubusercontent.com/veehaitch/482c2bce3f349ea76551b04b25ee3e60/raw/ad799b8c8a9b732ece63b3896cbb05e18769032f/3yy0njks8l23lw4l4pkgdj41vgsnxh8f-diffoscope-report.html

### `lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv`

Doesn't produce the same output.

- [Hydra build log][lj2z3sfxqcr3q3lp0q97lixlags3g1wn-cache]
- [Local build log][lj2z3sfxqcr3q3lp0q97lixlags3g1wn-check] (`nix-build --check`)
- [Difference between both logs][lj2z3sfxqcr3q3lp0q97lixlags3g1wn-diffoscope]

[lj2z3sfxqcr3q3lp0q97lixlags3g1wn-cache]: https://cache.nixos.org/log/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv
[lj2z3sfxqcr3q3lp0q97lixlags3g1wn-check]: https://gist.github.com/veehaitch/482c2bce3f349ea76551b04b25ee3e60/raw/ad799b8c8a9b732ece63b3896cbb05e18769032f/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-isl-0.20.drv.check.log
[lj2z3sfxqcr3q3lp0q97lixlags3g1wn-diffoscope]: https://htmlpreview.github.io/?https://gist.githubusercontent.com/veehaitch/482c2bce3f349ea76551b04b25ee3e60/raw/ad799b8c8a9b732ece63b3896cbb05e18769032f/lj2z3sfxqcr3q3lp0q97lixlags3g1wn-diffoscope-report.html

When looking at the differences between `3yy0njks8l23lw4l4pkgdj41vgsnxh8f` and `lj2z3sfxqcr3q3lp0q97lixlags3g1wn`, both have in common that some CCLD reordering happens (as you, @raboof, already mentioned). The most apparent difference is, however, the check for `-march=k8`, which succeeds for `lj2z3sfxqcr3q3lp0q97lixlags3g1wn` but doesn't for `3yy0njks8l23lw4l4pkgdj41vgsnxh8f`. From the Hydra logs alone, it's hard to tell if this flag ends up in calls to `gcc` but it could be an explanation for the major differences between the outputs.
