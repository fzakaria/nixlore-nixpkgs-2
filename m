From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libplacebo: 2.72.2 -> 3.104.0
Date: Fri, 01 Jan 2021 18:56:05 +0000
Message-ID: <108155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108155
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

~~This isn't ready yet. Seems like some breaking changes require a new mpv release:~~
```
[ 98/516] Compiling video/out/placebo/ra_pl.c
../video/out/placebo/ra_pl.c: In function ‘mppl_wrap_tex’:
../video/out/placebo/ra_pl.c:147:13: warning: ‘sample_mode’ is deprecated [-Wdeprecated-declarations]
  147 |             .src_linear = pltex->params.sample_mode == PL_TEX_SAMPLE_LINEAR,
      |             ^
In file included from ../video/out/placebo/ra_pl.h:4,
                 from ../video/out/placebo/ra_pl.c:4:
/nix/store/i8pw7slaskkkkifgww6xxpragxfykmhi-libplacebo-3.104.0/include/libplacebo/gpu.h:352:29: note: declared here
  352 |     enum pl_tex_sample_mode sample_mode PL_DEPRECATED;
      |                             ^~~~~~~~~~~
../video/out/placebo/ra_pl.c:148:13: warning: ‘address_mode’ is deprecated [-Wdeprecated-declarations]
  148 |             .src_repeat = pltex->params.address_mode == PL_TEX_ADDRESS_REPEAT,
      |             ^
In file included from ../video/out/placebo/ra_pl.h:4,
                 from ../video/out/placebo/ra_pl.c:4:
/nix/store/i8pw7slaskkkkifgww6xxpragxfykmhi-libplacebo-3.104.0/include/libplacebo/gpu.h:353:30: note: declared here
  353 |     enum pl_tex_address_mode address_mode PL_DEPRECATED;
      |                              ^~~~~~~~~~~~
../video/out/placebo/ra_pl.c: In function ‘blit_pl’:
../video/out/placebo/ra_pl.c:402:5: error: too many arguments to function ‘pl_tex_blit’
  402 |     pl_tex_blit(get_gpu(ra), dst->priv, src->priv, pldst, plsrc);
      |     ^~~~~~~~~~~
In file included from ../video/out/placebo/ra_pl.h:4,
                 from ../video/out/placebo/ra_pl.c:4:
/nix/store/i8pw7slaskkkkifgww6xxpragxfykmhi-libplacebo-3.104.0/include/libplacebo/gpu.h:458:6: note: declared here
  458 | void pl_tex_blit(const struct pl_gpu *gpu,
      |      ^~~~~~~~~~~

Waf: Leaving directory `/build/source/build'
Build failed
 -> task in 'objects' failed with exit status 1 (run with -v to display more information)
builder for '/nix/store/022m5a6k5nggr1bqrs0z4d4m3qzpw552-mpv-0.33.0.drv' failed with exit code 1
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/108155
base-commit: 288fb1f2ba2d7385c8574fe3ff5523612c5f8656
