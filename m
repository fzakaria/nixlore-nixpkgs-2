From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: devpi-client (via devpi-common)
Date: Sat, 13 May 2023 08:05:50 +0000
Message-ID: <231346.c1546592072@nixpkgs.nixlore.dev>
In-Reply-To: <231346@nixpkgs.nixlore.dev>
References: <231346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/231346#issuecomment-1546592072
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we have to mark this package as broken until a new upstream released is published. There are two others options but they are complicated or unsafe:
- override the packaging version of all devpi-common dependencies (setuptools, requests, ...): i don't know if we have overlays for `pythonPackages` but it seems a bit overkill.
- apply [this patch](https://github.com/fschulze/devpi/commit/2aba62c961653aa82181b201995ecbdcb63ce639) coming from a devpi maintainer but not released yet: i don't think we want to apply such kind of non well tested patch (while it would still be possbile to get devpi from an older nixpkgs revision). (Note also, this patch can't be directly applied). 

I explicitly asked for a new devpi release: https://github.com/devpi/devpi/issues/939#issuecomment-1546590528 

FYI, here is the output of: `nix why-depends --derivation /nix/store/5yfs0xf1269gifqi6fbwi4s610zsrd33-python3.10-devpi-common-3.7.2.drv /nix/store/5xbxrdrw6d2zs3895q8l7h55nkshb23s-python3.10-packaging-23.0.drv -a`
```
/nix/store/5yfs0xf1269gifqi6fbwi4s610zsrd33-python3.10-devpi-common-3.7.2.drv
├───/nix/store/vq37s5h4cp94fx2ngd301anlxlayrdak-python3.10-py-1.11.0.drv
│   └───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
│       └───/nix/store/5xbxrdrw6d2zs3895q8l7h55nkshb23s-python3.10-packaging-23.0.drv
├───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
│   └───/nix/store/25favcwr0xgzqlm3kv34fqdm16i5mq2y-python3.10-pytest-7.2.1.drv
│       ├───/nix/store/5xbxrdrw6d2zs3895q8l7h55nkshb23s-python3.10-packaging-23.0.drv
│       ├───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
│       ├───/nix/store/fpq7nnvllfw3ak8kjvnlylync2xy4x5l-python3.10-pluggy-1.0.0.drv
│       │   └───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
│       ├───/nix/store/mpj71m0f0inw4wrd6zcgii0nbwgls2b1-python3.10-iniconfig-2.0.0.drv
│       │   └───/nix/store/dzwbaklrnd6cwhackrli98jdv86akq19-python3.10-hatchling-1.13.0.drv
│       │       ├───/nix/store/5xbxrdrw6d2zs3895q8l7h55nkshb23s-python3.10-packaging-23.0.drv
│       │       └───/nix/store/fpq7nnvllfw3ak8kjvnlylync2xy4x5l-python3.10-pluggy-1.0.0.drv
│       ├───/nix/store/vq37s5h4cp94fx2ngd301anlxlayrdak-python3.10-py-1.11.0.drv
│       └───/nix/store/z9l3q3yvapy6ninrbj06wmv9m0pp2akc-python3.10-exceptiongroup-1.1.0.drv
│           └───/nix/store/g0gaid02abxqqna6230vp4cadlwhjx81-python3.10-flit-scm-1.7.0.drv
│               └───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
└───/nix/store/b6cf4v1bkjcr6f46cy6xappsyx4ml61q-python3.10-requests-2.28.2.drv
    ├───/nix/store/2ql17s6km24z7q8rcrkl8facvax3p41n-python3.10-pytest-xdist-3.2.1.drv
    │   ├───/nix/store/25favcwr0xgzqlm3kv34fqdm16i5mq2y-python3.10-pytest-7.2.1.drv
    │   ├───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
    │   ├───/nix/store/ni7f2vyyiw0b1rvk9bg44w6c1dwmq67w-python3.10-execnet-1.9.0.drv
    │   │   ├───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
    │   │   ├───/nix/store/qij37479jjmbfgc5qx4jl7b9205bzy35-python3.10-apipkg-3.0.1.drv
    │   │   │   ├───/nix/store/dzwbaklrnd6cwhackrli98jdv86akq19-python3.10-hatchling-1.13.0.drv
    │   │   │   ├───/nix/store/iy5cmcdc2nk08wv1jmlin0h7m7p23rpl-python3.10-hatch-vcs-0.3.0.drv
    │   │   │   │   ├───/nix/store/dzwbaklrnd6cwhackrli98jdv86akq19-python3.10-hatchling-1.13.0.drv
    │   │   │   │   ├───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
    │   │   │   │   ├───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    │   │   │   │   └───/nix/store/rbqkxmygh45xl69v3abi50svxgxb0k2a-git-2.40.1.drv
    │   │   │   │       ├───/nix/store/n25cn28b0nqa41fimnrgr9zjgir8dpvz-asciidoc-10.2.0.drv
    │   │   │   │       │   ├───/nix/store/25favcwr0xgzqlm3kv34fqdm16i5mq2y-python3.10-pytest-7.2.1.drv
    │   │   │   │       │   └───/nix/store/d5wj0i6yb6478yx34l4m2libbzndbrnm-python3.10-pytest-mock-3.10.0.drv
    │   │   │   │       │       ├───/nix/store/25favcwr0xgzqlm3kv34fqdm16i5mq2y-python3.10-pytest-7.2.1.drv
    │   │   │   │       │       ├───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
    │   │   │   │       │       ├───/nix/store/ivhp2z0y687ih1l0w56z51qkxhsqc9wy-python3.10-pytest-asyncio-0.20.3.drv
    │   │   │   │       │       │   ├───/nix/store/25favcwr0xgzqlm3kv34fqdm16i5mq2y-python3.10-pytest-7.2.1.drv
    │   │   │   │       │       │   └───/nix/store/zq9r07knjx27r1s295a6drz64mi2syqz-python3.10-setuptools-scm-7.1.0.drv
    │   │   │   │       │       └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    │   │   │   │       ├───/nix/store/fw3irmssgjl4yl24yw2snnx9sr219jhk-perl5.36.0-IO-Socket-SSL-2.068.drv
    │   │   │   │       │   └───/nix/store/a7qa4901qrrhqw4ih6c1rnf3xb4r99m7-perl5.36.0-Mozilla-CA-20200520.drv
    │   │   │   │       │       └───/nix/store/1mi5jxnc59y89k27y60z68g447wnp4nk-nss-cacert-3.86.drv
    │   │   │   │       │           └───/nix/store/5wr3fhzg3jsrdghawd7k36wbg3iv2cv9-python3.10-buildcatrust-0.1.3.drv
    │   │   │   │       │               └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    │   │   │   │       ├───/nix/store/47hpjqg7kwjzm6cxchggdasa16sjy6nq-perl5.36.0-Net-SMTP-SSL-1.04.drv
    │   │   │   │       │   └───/nix/store/fw3irmssgjl4yl24yw2snnx9sr219jhk-perl5.36.0-IO-Socket-SSL-2.068.drv
    │   │   │   │       └───/nix/store/x4w96myv2jvqpbzzijiid93blaw4dlm2-curl-8.0.1.drv
    │   │   │   │           └───/nix/store/qrccn5qarnw44hcs9s1nn4dsyqghgi80-brotli-1.0.9.drv
    │   │   │   │               └───/nix/store/wm8gqpjyv9yryn1blaxq6qa7nsffh7wk-cmake-3.25.3.drv
    │   │   │   │                   └───/nix/store/y75g68dnv6g4ipvbvgg8ycy5bisz370h-libarchive-3.6.2.drv
    │   │   │   │                       └───/nix/store/grff45m3c0bm8lj8mgw96q56gl9djriv-e2fsprogs-1.46.6.drv
    │   │   │   │                           └───/nix/store/1ap6jj6pc54b8ghclkzcmy4b2wqnphvw-fuse-2.9.9.drv
    │   │   │   │                               └───/nix/store/7xa179z1cvwfvsaqdw5qwr3avbys9hxz-fuse-3.11.0.drv
    │   │   │   │                                   ├───/nix/store/rdac7kymx1pvszi3nzrrqcj4z12adwsn-ninja-1.11.1.drv
    │   │   │   │                                   │   └───/nix/store/n25cn28b0nqa41fimnrgr9zjgir8dpvz-asciidoc-10.2.0.drv
    │   │   │   │                                   └───/nix/store/83lymyphi444pdj8ry3z8snsq0927a0d-meson-1.1.0.drv
    │   │   │   │                                       └───/nix/store/rdac7kymx1pvszi3nzrrqcj4z12adwsn-ninja-1.11.1.drv
    │   │   │   └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    │   │   ├───/nix/store/vq37s5h4cp94fx2ngd301anlxlayrdak-python3.10-py-1.11.0.drv
    │   │   └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    │   ├───/nix/store/w0chby8a4virimymkmpyf2i77jj4q8m5-python3.10-filelock-3.9.0.drv
    │   │   ├───/nix/store/dzwbaklrnd6cwhackrli98jdv86akq19-python3.10-hatchling-1.13.0.drv
    │   │   ├───/nix/store/iy5cmcdc2nk08wv1jmlin0h7m7p23rpl-python3.10-hatch-vcs-0.3.0.drv
    │   │   └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    │   └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    ├───/nix/store/d5wj0i6yb6478yx34l4m2libbzndbrnm-python3.10-pytest-mock-3.10.0.drv
    ├───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    ├───/nix/store/3wzkznlcjl5q13s3wbsry1f5zxilc0h1-python3.10-charset-normalizer-3.0.1.drv
    │   └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    ├───/nix/store/52bk3pqbcqfi2hwkmv53jggpilpav0kd-python3.10-idna-3.4.drv
    │   └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    ├───/nix/store/cl628600gyabig8mg37fzqz5flim69gq-python3.10-certifi-2022.12.07.drv
    │   ├───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    │   └───/nix/store/1mi5jxnc59y89k27y60z68g447wnp4nk-nss-cacert-3.86.drv
    ├───/nix/store/4ibcxk9c3xjyilb6qql2ycyqsg76c8y1-python3.10-brotlicffi-1.0.9.2.drv
    │   ├───/nix/store/vkcxy1a78g1vgqkkm6p5ffd457hlk5ll-python3.10-cffi-1.15.1.drv
    │   │   └───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
    │   └───/nix/store/qrccn5qarnw44hcs9s1nn4dsyqghgi80-brotli-1.0.9.drv
    └───/nix/store/6j1mpwsm91r3ivjpk5x0qs15mp5vlap0-python3.10-urllib3-1.26.14.drv
        └───/nix/store/lb736bdk71nwnrbyx90vyy7l41b1lrsm-python3.10-brotli-1.0.9.drv
            ├───/nix/store/yfdzrs5nfhmnjflm7dx3vvd47zcs75hf-pytest-check-hook.drv
            └───/nix/store/hh0yg28xpj2g4hz6x2kjh9dibsbahdqc-source.drv
                ├───/nix/store/1mi5jxnc59y89k27y60z68g447wnp4nk-nss-cacert-3.86.drv
                └───/nix/store/imf4h84i6x7hrfj14g3jacj7xpmjva83-git-minimal-2.40.1.drv
                    └───/nix/store/x4w96myv2jvqpbzzijiid93blaw4dlm2-curl-8.0.1.drv
```
