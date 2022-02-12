From: "risolij" <risolij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Building `remarshal` package fails on determining `tomlkit` version
Date: Sat, 12 Feb 2022 04:00:18 +0000
Message-ID: <159423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159423
X-GitHub-Login: risolij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
tomlkit fails to find available version

### Steps To Reproduce
Steps to reproduce the behavior:
```console
[user@system:~]$ nix-shell -p remarshal

this derivation will be built:
  /nix/store/1g28d5b91w01irxpqry05a0vrhzays05-remarshal-0.14.0.drv
building '/nix/store/1g28d5b91w01irxpqry05a0vrhzays05-remarshal-0.14.0.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pip-build-hook
Using pipBuildPhase
Using pipShellHook
Sourcing pip-install-hook
Using pipInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing pytest-check-hook
Using pytestCheckPhase
unpacking sources
unpacking source archive /nix/store/038fdkijm2z33g8g5wgqvpmxzqfs11x4-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/test_remarshal.py
patching sources
configuring
no configure script, doing nothing
building
Executing pipBuildPhase
Creating a wheel...
WARNING: The directory '/homeless-shelter/.cache/pip' or its parent directory is not owned or is not writable by the current user. The cache has been disabled. Check the permissions and owner of that directory. If executing pip with sudo, you should use sudo's -H flag.
Processing /build/source
  Running command /nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9 /nix/store/yfwbxnn1j32nyfhi2yzx859dij4xgl3s-python3.9-pip-21.3.1/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py prepare_metadata_for_build_wheel /build/tmplv8ppzw5
  Preparing metadata (pyproject.toml) ... done
Building wheels for collected packages: remarshal
  Running command /nix/store/afi0ysqw20yiiw2gr2d28dx40bc4ddf8-python3-3.9.10/bin/python3.9 /nix/store/yfwbxnn1j32nyfhi2yzx859dij4xgl3s-python3.9-pip-21.3.1/lib/python3.9/site-packages/pip/_vendor/pep517/in_process/_in_process.py build_wheel /build/tmp4m0bxdik
  Building wheel for remarshal (pyproject.toml) ... done
  Created wheel for remarshal: filename=remarshal-0.14.0-py3-none-any.whl size=6021 sha256=b36d47d7c1dd95320608a5bbd7474cf3efc1802652024067f96adcbd3e40d285
  Stored in directory: /build/pip-ephem-wheel-cache-xb0f_trb/wheels/4e/ad/e4/8b34a2d71a66bf6c38e937ebdd6e1b8340c5ad8008d77a009a
Successfully built remarshal
Finished creating a wheel...
Finished executing pipBuildPhase
installing
Executing pipInstallPhase
/build/source/dist /build/source
Processing ./remarshal-0.14.0-py3-none-any.whl
Requirement already satisfied: u-msgpack-python<3.0,>=2.6 in /nix/store/nm9kasrf7iq4n2vv7lf6vma7y0yrrc1d-python3.9-u-msgpack-python-2.7.1/lib/python3.9/site-packages (from remarshal==0.14.0) (2.7.1)
Requirement already satisfied: cbor2<6.0,>=5.1 in /nix/store/58ca4fc7wzsc2d2xmxywyx7669q4n0m8-python3.9-cbor2-5.4.2/lib/python3.9/site-packages (from remarshal==0.14.0) (5.4.2)
Requirement already satisfied: PyYAML in /nix/store/px28dhnb50z2cj2gg630m5dxplwc4wmk-python3.9-PyYAML-6.0/lib/python3.9/site-packages (from remarshal==0.14.0) (6.0)
ERROR: Could not find a version that satisfies the requirement tomlkit<0.8,>=0.7 (from remarshal) (from versions: none)
ERROR: No matching distribution found for tomlkit<0.8,>=0.7
error: builder for '/nix/store/1g28d5b91w01irxpqry05a0vrhzays05-remarshal-0.14.0.drv' failed with exit code 1;
       last 10 log lines:
       > Finished executing pipBuildPhase
       > installing
       > Executing pipInstallPhase
       > /build/source/dist /build/source
       > Processing ./remarshal-0.14.0-py3-none-any.whl
       > Requirement already satisfied: u-msgpack-python<3.0,>=2.6 in /nix/store/nm9kasrf7iq4n2vv7lf6vma7y0yrrc1d-python3.9-u-msgpack-python-2.7.1/lib/python3.9/site-packages (from remarshal==0.14.0) (2.7.1)
       > Requirement already satisfied: cbor2<6.0,>=5.1 in /nix/store/58ca4fc7wzsc2d2xmxywyx7669q4n0m8-python3.9-cbor2-5.4.2/lib/python3.9/site-packages (from remarshal==0.14.0) (5.4.2)
       > Requirement already satisfied: PyYAML in /nix/store/px28dhnb50z2cj2gg630m5dxplwc4wmk-python3.9-PyYAML-6.0/lib/python3.9/site-packages (from remarshal==0.14.0) (6.0)
       > ERROR: Could not find a version that satisfies the requirement tomlkit<0.8,>=0.7 (from remarshal) (from versions: none)
       > ERROR: No matching distribution found for tomlkit<0.8,>=0.7
       For full logs, run 'nix log /nix/store/1g28d5b91w01irxpqry05a0vrhzays05-remarshal-0.14.0.drv'.
```
### Expected behavior
Successful build
```console
[user@system:~]$ nix-shell -p remarshal -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/9e27e2e6bbc1e72f73fff75f669b7be53d0bba62.tar.gz

these 57 paths will be fetched (92.64 MiB download, 378.01 MiB unpacked):
  /nix/store/0h727128bda2fyfyn5y2jpyd68ix05iv-python3.9-cbor2-5.4.2
  /nix/store/12z1nc5fmif2z7wian28n55j61acbmny-glibc-2.33-59-dev
  /nix/store/1mhhdzc1x7z8xm0jqmgi0fisc9ibx9q8-bash-interactive-5.1-p8-info
  /nix/store/1wpsfigskgxsm6j73x2rhcbc7xig1z8y-python3.9-u-msgpack-python-2.7.1
  /nix/store/2ah5bynj7yb45vzqlga3dhvpi1lrawg4-glibc-2.33-59-bin
  /nix/store/2bjc53959kfqmaixvjba2vdxzi90drk1-diffutils-3.8
  /nix/store/3p96qwx1bgdjmam1whg3f728kkz8svl4-gnused-4.8
  /nix/store/6a78d8jqv9wcby2qcwh26bfmn3fglicy-bzip2-1.0.6.0.2
  /nix/store/6in9l3cij07lmxzl6pfis6a90hs5wlj1-pcre-8.44
  /nix/store/75fx9v2b6my3f7f5p41k8v3ckw0s606a-tzdata-2021c
  /nix/store/79zvzq15mga6bgk5phnmw0fd2pnpim9v-bash-interactive-5.1-p8
  /nix/store/7nxdlpnia3sh5vjmh03z6fri5xzahyv6-bzip2-1.0.6.0.2-bin
  /nix/store/8jw7q260l0q5yygr2n2wiya9qfmpmihp-libffi-3.4.2
  /nix/store/8x1kf2pcaw45b8yvvk49d0dnk3vvgyzj-findutils-4.8.0
  /nix/store/96n2v3w5b1ljgk7d6bj5drx62zj0g453-attr-2.5.1
  /nix/store/abcwf1xaq3c28ndwsmr27qs8rvyb00h7-xz-5.2.5
  /nix/store/bwhz3l5gilp2i3zw6a42vvwbx5ba9gf9-readline-6.3p08
  /nix/store/bwlh333gnyiz1rkrwlg7k1cjdrsb3h6z-libyaml-0.2.5
  /nix/store/c3rv4b8yh5l7aj32qpgf396a88pch873-remarshal-0.14.0
  /nix/store/cy16g00wz62ng3fgn98di1jnzavwqasa-sqlite-3.36.0
  /nix/store/djzp1jb0mvfvcdc3vq1q9cwd5w9nmysd-python3.9-six-1.16.0
  /nix/store/dzlbars3xgx3jh2hkldwavy0crkg328h-readline-8.1p0
  /nix/store/fh3cdchz3x43znd5sahi2fy0fz3pwqj9-expand-response-params
  /nix/store/g05qzsx7dk2bg689p9ixms74xvmk81nh-gnutar-1.34
  /nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev
  /nix/store/gkzmfpb04ddb7phzj8g9sl6saxzprssg-gcc-wrapper-10.3.0
  /nix/store/h4iwyl9sq4myqdji0lbfb91gv44psvyl-gnumake-4.3
  /nix/store/ha92cx3i09936zbgl6icm9mwhr1ql3gh-patch-2.7.6
  /nix/store/hfr669ba6q6a0ignn3kz6c8d8x1rs8gm-python3.9-PyYAML-5.4.1.1
  /nix/store/hk73982nqs66dyi88kw6y889q4rf430f-gdbm-1.20
  /nix/store/hnnlhlsn0qbf166b88kr5kynq4dxal13-patchelf-0.13
  /nix/store/jjv2lgwg9a5wg88xaa195fa47r6skfiz-ncurses-6.2
  /nix/store/jpwwmid642idp862i1r2pjjgd3nxigsv-python3.9-python-dateutil-2.8.2
  /nix/store/k8qjik2a44ljdx48lmin2byz77ssrngk-stdenv-linux
  /nix/store/kb6iwp7acy1wibygx7phvpd24z2nqn03-bash-interactive-5.1-p8-man
  /nix/store/lf40fxjxv40kbnm6km01c0jsq19s01w7-xz-5.2.5-bin
  /nix/store/ligwjs9jslf1na0mxzycjd1lvpqrr2fn-openssl-1.1.1l
  /nix/store/lyxhyabrx6yi7wk1z0jcn3fdq7yjmgx6-gzip-1.11
  /nix/store/m756011mkf1i0ki78i8y6ac3gf8qphvi-gcc-10.3.0-lib
  /nix/store/mrqrvina0lfgrvdzfyri7sw9vxy6pyms-gcc-10.3.0
  /nix/store/p5vzzd8wfmfvjpmacbsvgmjalp29awwq-python3.9-tomlkit-0.7.2
  /nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10
  /nix/store/rbqplhv2s539liymkvm3zbjj9lvgzpd5-binutils-2.35.2
  /nix/store/s0c1m63ajbd63aw3qsd3823dwffr55h7-gnugrep-3.7
  /nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2
  /nix/store/v1d8l3zqnia3hccqd0701szhlx22g54z-bash-5.1-p8
  /nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14
  /nix/store/vjq3q7dq8vmc13c3py97v27qwizvq7fd-glibc-2.33-59
  /nix/store/wgfs5b2l6jbn82rcd1dpc3fqgx9054h1-ed-1.17
  /nix/store/wl02plhc6zf84m6x9984l42wnnnbly5m-python3-3.9.6
  /nix/store/wrw3b1mp1dc5hvzbqi6dr37yslxvjxxk-coreutils-9.0
  /nix/store/xa3xdjy1pifx8nwcxd75jmsx9n6jch97-bash-interactive-5.1-p8-doc
  /nix/store/xdbd16gax9kiw39lxzv2946jwssf4sx8-acl-2.3.1
  /nix/store/ylc5l0bk2a128xlw5p330nfc7sripw6y-gawk-5.1.1
  /nix/store/yzhsc36b7mdp2gd9xa35hwfw7aaj366c-zlib-1.2.11
  /nix/store/z3fj7lv606mcdllhg0q7d98lpgc7b21z-binutils-wrapper-2.35.2
  /nix/store/zdvpgnclkdalwx49qmdny7mpnz1bimh2-expat-2.4.1
copying path '/nix/store/xa3xdjy1pifx8nwcxd75jmsx9n6jch97-bash-interactive-5.1-p8-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/kb6iwp7acy1wibygx7phvpd24z2nqn03-bash-interactive-5.1-p8-man' from 'https://cache.nixos.org'...
copying path '/nix/store/1mhhdzc1x7z8xm0jqmgi0fisc9ibx9q8-bash-interactive-5.1-p8-info' from 'https://cache.nixos.org'...
copying path '/nix/store/75fx9v2b6my3f7f5p41k8v3ckw0s606a-tzdata-2021c' from 'https://cache.nixos.org'...
copying path '/nix/store/qbdsd82q5fyr0v31cvfxda0n0h7jh03g-libunistring-0.9.10' from 'https://cache.nixos.org'...
copying path '/nix/store/vafyy0lx82py8403bvkaki34i5bpin2n-linux-headers-5.14' from 'https://cache.nixos.org'...
copying path '/nix/store/scz4zbxirykss3hh5iahgl39wk9wpaps-libidn2-2.3.2' from 'https://cache.nixos.org'...
copying path '/nix/store/vjq3q7dq8vmc13c3py97v27qwizvq7fd-glibc-2.33-59' from 'https://cache.nixos.org'...
copying path '/nix/store/6a78d8jqv9wcby2qcwh26bfmn3fglicy-bzip2-1.0.6.0.2' from 'https://cache.nixos.org'...
copying path '/nix/store/96n2v3w5b1ljgk7d6bj5drx62zj0g453-attr-2.5.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v1d8l3zqnia3hccqd0701szhlx22g54z-bash-5.1-p8' from 'https://cache.nixos.org'...
copying path '/nix/store/fh3cdchz3x43znd5sahi2fy0fz3pwqj9-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/wgfs5b2l6jbn82rcd1dpc3fqgx9054h1-ed-1.17' from 'https://cache.nixos.org'...
copying path '/nix/store/zdvpgnclkdalwx49qmdny7mpnz1bimh2-expat-2.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/ylc5l0bk2a128xlw5p330nfc7sripw6y-gawk-5.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/m756011mkf1i0ki78i8y6ac3gf8qphvi-gcc-10.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/hk73982nqs66dyi88kw6y889q4rf430f-gdbm-1.20' from 'https://cache.nixos.org'...
copying path '/nix/store/2ah5bynj7yb45vzqlga3dhvpi1lrawg4-glibc-2.33-59-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/xdbd16gax9kiw39lxzv2946jwssf4sx8-acl-2.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/h4iwyl9sq4myqdji0lbfb91gv44psvyl-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/3p96qwx1bgdjmam1whg3f728kkz8svl4-gnused-4.8' from 'https://cache.nixos.org'...
copying path '/nix/store/7nxdlpnia3sh5vjmh03z6fri5xzahyv6-bzip2-1.0.6.0.2-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/lyxhyabrx6yi7wk1z0jcn3fdq7yjmgx6-gzip-1.11' from 'https://cache.nixos.org'...
copying path '/nix/store/8jw7q260l0q5yygr2n2wiya9qfmpmihp-libffi-3.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/wrw3b1mp1dc5hvzbqi6dr37yslxvjxxk-coreutils-9.0' from 'https://cache.nixos.org'...
copying path '/nix/store/g05qzsx7dk2bg689p9ixms74xvmk81nh-gnutar-1.34' from 'https://cache.nixos.org'...
copying path '/nix/store/bwlh333gnyiz1rkrwlg7k1cjdrsb3h6z-libyaml-0.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/jjv2lgwg9a5wg88xaa195fa47r6skfiz-ncurses-6.2' from 'https://cache.nixos.org'...
copying path '/nix/store/ligwjs9jslf1na0mxzycjd1lvpqrr2fn-openssl-1.1.1l' from 'https://cache.nixos.org'...
copying path '/nix/store/ha92cx3i09936zbgl6icm9mwhr1ql3gh-patch-2.7.6' from 'https://cache.nixos.org'...
copying path '/nix/store/12z1nc5fmif2z7wian28n55j61acbmny-glibc-2.33-59-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hnnlhlsn0qbf166b88kr5kynq4dxal13-patchelf-0.13' from 'https://cache.nixos.org'...
copying path '/nix/store/6in9l3cij07lmxzl6pfis6a90hs5wlj1-pcre-8.44' from 'https://cache.nixos.org'...
copying path '/nix/store/abcwf1xaq3c28ndwsmr27qs8rvyb00h7-xz-5.2.5' from 'https://cache.nixos.org'...
copying path '/nix/store/2bjc53959kfqmaixvjba2vdxzi90drk1-diffutils-3.8' from 'https://cache.nixos.org'...
copying path '/nix/store/8x1kf2pcaw45b8yvvk49d0dnk3vvgyzj-findutils-4.8.0' from 'https://cache.nixos.org'...
copying path '/nix/store/yzhsc36b7mdp2gd9xa35hwfw7aaj366c-zlib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/bwhz3l5gilp2i3zw6a42vvwbx5ba9gf9-readline-6.3p08' from 'https://cache.nixos.org'...
copying path '/nix/store/dzlbars3xgx3jh2hkldwavy0crkg328h-readline-8.1p0' from 'https://cache.nixos.org'...
copying path '/nix/store/s0c1m63ajbd63aw3qsd3823dwffr55h7-gnugrep-3.7' from 'https://cache.nixos.org'...
copying path '/nix/store/lf40fxjxv40kbnm6km01c0jsq19s01w7-xz-5.2.5-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/rbqplhv2s539liymkvm3zbjj9lvgzpd5-binutils-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/mrqrvina0lfgrvdzfyri7sw9vxy6pyms-gcc-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/cy16g00wz62ng3fgn98di1jnzavwqasa-sqlite-3.36.0' from 'https://cache.nixos.org'...
copying path '/nix/store/79zvzq15mga6bgk5phnmw0fd2pnpim9v-bash-interactive-5.1-p8' from 'https://cache.nixos.org'...
copying path '/nix/store/wl02plhc6zf84m6x9984l42wnnnbly5m-python3-3.9.6' from 'https://cache.nixos.org'...
copying path '/nix/store/gd7ihraqqpginv5cmhgk347nfn2iiqkj-bash-interactive-5.1-p8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/z3fj7lv606mcdllhg0q7d98lpgc7b21z-binutils-wrapper-2.35.2' from 'https://cache.nixos.org'...
copying path '/nix/store/hfr669ba6q6a0ignn3kz6c8d8x1rs8gm-python3.9-PyYAML-5.4.1.1' from 'https://cache.nixos.org'...
copying path '/nix/store/djzp1jb0mvfvcdc3vq1q9cwd5w9nmysd-python3.9-six-1.16.0' from 'https://cache.nixos.org'...
copying path '/nix/store/0h727128bda2fyfyn5y2jpyd68ix05iv-python3.9-cbor2-5.4.2' from 'https://cache.nixos.org'...
copying path '/nix/store/p5vzzd8wfmfvjpmacbsvgmjalp29awwq-python3.9-tomlkit-0.7.2' from 'https://cache.nixos.org'...
copying path '/nix/store/1wpsfigskgxsm6j73x2rhcbc7xig1z8y-python3.9-u-msgpack-python-2.7.1' from 'https://cache.nixos.org'...
copying path '/nix/store/jpwwmid642idp862i1r2pjjgd3nxigsv-python3.9-python-dateutil-2.8.2' from 'https://cache.nixos.org'...
copying path '/nix/store/c3rv4b8yh5l7aj32qpgf396a88pch873-remarshal-0.14.0' from 'https://cache.nixos.org'...
copying path '/nix/store/gkzmfpb04ddb7phzj8g9sl6saxzprssg-gcc-wrapper-10.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/k8qjik2a44ljdx48lmin2byz77ssrngk-stdenv-linux' from 'https://cache.nixos.org'...
```
### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.7, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.7.0pre20220127_558c4ee`
 - channels(req): `"home-manager, nixos"`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159423
