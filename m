From: "jaybosamiya" <jaybosamiya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failure in installing `texlive.combined.scheme-full` on M1 Mac due to "manman5"
Date: Wed, 16 Nov 2022 00:32:26 +0000
Message-ID: <201415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201415
X-GitHub-Login: jaybosamiya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Trying to install texlive full does not work due to `manman5`; medium works fine.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-env -iA nixpkgs.texlive.combined.scheme-full`
2. Notice the error: `getting status of '/nix/store/vx417mixqb256ym6cdqb3clfxq1b63gk-texlive-bin-2021-doc/doc/manman5': No such file or directory`

### Expected behavior
It should install without failing. From a quick look at the error (and relevant dir), it appears that `man/man5` should be used rather than `manman5`.

### Screenshots
```console
$ nix-env -iA nixpkgs.texlive.combined.scheme-full
installing 'texlive-combined-full-2021-final'
these 3966 paths will be fetched (1273.68 MiB download, 3396.35 MiB unpacked):
  /nix/store/00q001zbs5b00qal1v4fy650xjlk8i4r-texlive-eijkhout-15878
  /nix/store/00q2l5fhs69x0macb45r6c7qp2yqjq32-texlive-bxtexlogo-0.4
  /nix/store/00rghj0k9lfx4h4gqhkf3i9i84bkb7fl-texlive-currfile-0.7d
  /nix/store/00shj40r10mzzjhn4vbsfq33xn3g8lak-texlive-textpath-1.6
  /nix/store/010z2nvsn7ffqhppakg6prrqpvdvlv2j-texlive-nuc-0.1
  /nix/store/011r8qs3ggg40mp58gmnhyyygnhyfybf-texlive-datetime2-irish-1.1
[...snipped...]
  /nix/store/zyy173xs8n9nji250f6bdz6hvs6dq4k4-texlive-beamertheme-trigon-0.6.4
  /nix/store/zzabhgx2r1296rcaj36f6v212pk42hxa-texlive-abntex2-1.9.7
  /nix/store/zzi616yr4kq4rpdywxaxfixi91f8w98y-texlive-spectral-57296
  /nix/store/zzw9bpj4nnqdmm048biy29kilcl1hjmr-texlive-uantwerpendocs-4.3
  /nix/store/zzy1clxl8j7fayxjzx14kbk1pbr97p3i-texlive-enigma-0.1
copying path '/nix/store/795z622pbf9lk65n97xq0ynwhj34kcbd-texlive-12many-0.3' from 'https://cache.nixos.org'...
copying path '/nix/store/9bl3cc1zql936j1q904bqbqihi242fiv-cups-2.2.6-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nd4289wl1lg5jm4f8bzivgj8w4fi7baq-ghostscript-fonts' from 'https://cache.nixos.org'...
copying path '/nix/store/j28i8m996ixzkra99hipip29x2962fhp-harfbuzz-5.2.0' from 'https://cache.nixos.org'...
copying path '/nix/store/04ylawavggx8l59q8wbpn3vqrlc97ylq-ijs-9.56.1' from 'https://cache.nixos.org'...
copying path '/nix/store/i3l9zxgndkrqz2ywinpi3pb5y51xxjmp-jbig2dec-0.19' from 'https://cache.nixos.org'...
[...snipped...]
copying path '/nix/store/vi1n97bmrwqp3hpcximipn7yzycwnv4z-texlive-zxjatype-0.7' from 'https://cache.nixos.org'...
copying path '/nix/store/d1vzyqq8zfjw05x46rxlnxmh6swcksf3-texlive-zztex-17.7' from 'https://cache.nixos.org'...
copying path '/nix/store/ndf7k2b251vddvrl40pw4zdzwcbw48h0-zziplib-0.13.72' from 'https://cache.nixos.org'...
copying path '/nix/store/fxfpmbivid6brr97lsvwrwrb0yd6pkix-texlive-core-big.bin-2021-luahbtex' from 'https://cache.nixos.org'...
copying path '/nix/store/84ngmkyi651mdarj4k7v2zaxvrp4lrnc-texlive-core-big.bin-2021-luajittex' from 'https://cache.nixos.org'...
copying path '/nix/store/z965sw7p0zkqpp78wq0dl0ll7l971301-texlive-core-big.bin-2021-luatex' from 'https://cache.nixos.org'...
copying path '/nix/store/448bbrg9jv0116g3y2ly9iv09szhgvv3-texlive-combined-full-2021-final' from 'https://cache.nixos.org'...
building '/nix/store/i52lsdn7mmcfvc3wmqjy6a5zdbrb3bjl-user-environment.drv'...
error: getting status of '/nix/store/vx417mixqb256ym6cdqb3clfxq1b63gk-texlive-bin-2021-doc/doc/manman5': No such file or directory
error: builder for '/nix/store/i52lsdn7mmcfvc3wmqjy6a5zdbrb3bjl-user-environment.drv' failed with exit code 1;
       last 1 log lines:
       > error: getting status of '/nix/store/vx417mixqb256ym6cdqb3clfxq1b63gk-texlive-bin-2021-doc/doc/manman5': No such file or directory
       For full logs, run 'nix log /nix/store/i52lsdn7mmcfvc3wmqjy6a5zdbrb3bjl-user-environment.drv'.
```

### Additional context
`nix-env -iA nixpkgs.texlive.combined.scheme-medium` works fine.

I am running this on an M1 Mac, and haven't tested on any other platform.

### Notify maintainers
@veprbl [(?)](https://github.com/NixOS/nixpkgs/blob/013fcdd106823416918004bb684c3c186d3c460f/pkgs/tools/typesetting/tex/texlive/default.nix#L201)

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.6.0, macOS 12.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `""`
 - channels(jay): `"nixpkgs"`
 - nixpkgs: `/Users/jay/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201415
