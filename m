From: "yvan-sraka" <yvan-sraka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] blst: init at 0.3.10
Date: Thu, 29 Jun 2023 09:33:40 +0000
Message-ID: <220486.rc1246383404@nixpkgs.nixlore.dev>
In-Reply-To: <220486.rc1244838267@nixpkgs.nixlore.dev>
References: <220486@nixpkgs.nixlore.dev> <220486.rc1244838267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220486#discussion_r1246383404
X-GitHub-Login: yvan-sraka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/blst/default.nix b/pkgs/development/libraries/blst/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +stdenv.mkDerivation ( finalAttrs: {
> +  name = "blst-0.3.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "supranational";
> +    repo = "blst";
> +    rev = "03b5124029979755c752eec45f3c29674b558446";
> +    hash = "01m28xxmm1x7riwyax7v9rycwl5isi06h2b2hl4gxnnylkayisn5";

It appears both work, but yes the empty hash suggest to rather to use `-` separator:
```
% nix repl                                                             
Welcome to Nix 2.13.3. Type :? for help.

nix-repl> pkgs = import <nixpkgs> {}

nix-repl> pkgs.libblst               
warning: found empty hash, assuming 'sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA='
«derivation /nix/store/9p5xb8ygbgf2pf2mq1w1vhrcghflx8wd-blst-0.3.10.drv»

yvan@X230 ~/nixpkgs (git)-[master] % nix-build /nix/store/9p5xb8ygbgf2pf2mq1w1vhrcghflx8wd-blst-0.3.10.drv
these 2 derivations will be built:
  /nix/store/8vdc08f3b8cs5i1zkrpzflk7aw7fcrwa-source.drv
  /nix/store/9p5xb8ygbgf2pf2mq1w1vhrcghflx8wd-blst-0.3.10.drv
these 20 paths will be fetched (4.34 MiB download, 18.12 MiB unpacked):
  /nix/store/0k5dhghrssfd0fs0bkvaw698w6666v9g-mirrors-list
  /nix/store/2nmqzvgf4rnjvpjsdkycf41lf63br42a-unzip-6.0
  /nix/store/2zc9s4cbdq1cnzimhqj5mv71qa3xpcp7-libkrb5-1.20.1-dev
  /nix/store/7vwvn3d5yb5yb3vdv9iv4321ckx4paf9-nss-cacert-3.86
  /nix/store/8sqpilc7xz92rs2d3i2l54ahhbpir1jg-curl-7.88.0-bin
  /nix/store/aq06nz8mq5nxkccasnj94zdk9pfqi2vs-openssl-3.0.8
  /nix/store/dawkj271851d8kpxz97grfsryjzlhsjj-glibc-locales-2.35-224
  /nix/store/f0j5grk3yf8pnml676jrcph4a88g8c2g-curl-7.88.0-dev
  /nix/store/facpy8mrdga06s4vcfzampl1b3rdh2kx-libssh2-1.10.0
  /nix/store/hf066cp95jiq13xl46s2zrdi94qvqlvv-openssl-3.0.8-dev
  /nix/store/hixx5vvivfzwj8cil0a5sfxbqp7lvb1d-nghttp2-1.51.0
  /nix/store/hwka9k94awxf8yq99rp7x0zbwksha5a7-curl-7.88.0
  /nix/store/jij4waw18na5smksrxfwzky7nd0hf2m6-curl-7.88.0-man
  /nix/store/mm2g3f5s75618ck1q4niyl1k57vx88ha-nghttp2-1.51.0-bin
  /nix/store/mpds2vrlb6m0yxs23fi6gs4z7y7h7ljr-nghttp2-1.51.0-lib
  /nix/store/qgqsyg7gmqy3fz6shvzhcc7m7pkfw2ig-zlib-1.2.13-dev
  /nix/store/rwfwqrvs6sjflbzc8wnkj57mnv94s40s-libkrb5-1.20.1
  /nix/store/ylgmlavny0m9afvqmki0w7wciprhvk69-nghttp2-1.51.0-dev
  /nix/store/zfsf3gffd6myvlkly4hb4cdndbb7dyic-openssl-3.0.8-bin
  /nix/store/zs3v6nqczpgs8v9pnk528p6kkr8h46f2-libssh2-1.10.0-dev
copying path '/nix/store/dawkj271851d8kpxz97grfsryjzlhsjj-glibc-locales-2.35-224' from 'https://cache.nixos.org'...
copying path '/nix/store/0k5dhghrssfd0fs0bkvaw698w6666v9g-mirrors-list' from 'https://cache.nixos.org'...
copying path '/nix/store/7vwvn3d5yb5yb3vdv9iv4321ckx4paf9-nss-cacert-3.86' from 'https://cache.nixos.org'...
copying path '/nix/store/jij4waw18na5smksrxfwzky7nd0hf2m6-curl-7.88.0-man' from 'https://cache.nixos.org'...
copying path '/nix/store/rwfwqrvs6sjflbzc8wnkj57mnv94s40s-libkrb5-1.20.1' from 'https://cache.nixos.org'...
copying path '/nix/store/hixx5vvivfzwj8cil0a5sfxbqp7lvb1d-nghttp2-1.51.0' from 'https://cache.nixos.org'...
copying path '/nix/store/mm2g3f5s75618ck1q4niyl1k57vx88ha-nghttp2-1.51.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/mpds2vrlb6m0yxs23fi6gs4z7y7h7ljr-nghttp2-1.51.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/aq06nz8mq5nxkccasnj94zdk9pfqi2vs-openssl-3.0.8' from 'https://cache.nixos.org'...
copying path '/nix/store/2nmqzvgf4rnjvpjsdkycf41lf63br42a-unzip-6.0' from 'https://cache.nixos.org'...
copying path '/nix/store/qgqsyg7gmqy3fz6shvzhcc7m7pkfw2ig-zlib-1.2.13-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/2zc9s4cbdq1cnzimhqj5mv71qa3xpcp7-libkrb5-1.20.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/ylgmlavny0m9afvqmki0w7wciprhvk69-nghttp2-1.51.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/zfsf3gffd6myvlkly4hb4cdndbb7dyic-openssl-3.0.8-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/facpy8mrdga06s4vcfzampl1b3rdh2kx-libssh2-1.10.0' from 'https://cache.nixos.org'...
copying path '/nix/store/zs3v6nqczpgs8v9pnk528p6kkr8h46f2-libssh2-1.10.0-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/hwka9k94awxf8yq99rp7x0zbwksha5a7-curl-7.88.0' from 'https://cache.nixos.org'...
copying path '/nix/store/hf066cp95jiq13xl46s2zrdi94qvqlvv-openssl-3.0.8-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/8sqpilc7xz92rs2d3i2l54ahhbpir1jg-curl-7.88.0-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/f0j5grk3yf8pnml676jrcph4a88g8c2g-curl-7.88.0-dev' from 'https://cache.nixos.org'...
building '/nix/store/8vdc08f3b8cs5i1zkrpzflk7aw7fcrwa-source.drv'...

trying https://github.com/supranational/blst/archive/03b5124029979755c752eec45f3c29674b558446.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
100  526k    0  526k    0     0   779k      0 --:--:-- --:--:-- --:--:--  779k
unpacking source archive /build/03b5124029979755c752eec45f3c29674b558446.tar.gz
error: hash mismatch in fixed-output derivation '/nix/store/8vdc08f3b8cs5i1zkrpzflk7aw7fcrwa-source.drv':
         specified: sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA=
            got:    sha256-xero1aTe2v4IhWIJaEDUsVDOfE77dOV5zKeHWntHogY=
error: 1 dependencies of derivation '/nix/store/9p5xb8ygbgf2pf2mq1w1vhrcghflx8wd-blst-0.3.10.drv' failed to build
```
