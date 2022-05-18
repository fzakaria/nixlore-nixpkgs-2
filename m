From: "bdd" <bdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-modules/packages: Improve `checkFlags` handling
Date: Wed, 18 May 2022 22:48:53 +0000
Message-ID: <171177.c1130666432@nixpkgs.nixlore.dev>
In-Reply-To: <171177@nixpkgs.nixlore.dev>
References: <171177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171177#issuecomment-1130666432
X-GitHub-Login: bdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think only a handful of Go based packages were flying under the radar before this change. You can check the build logs and search for "running tests" and see how no unit test under subdirectories are run because the same tests from top level are run again for each sub-directory
- [kompose](https://hydra.nixos.org/log/6cryi2xqr7rnaikymbyga1cvi0wbyk6v-kompose-1.26.1.drv)
- [delve](https://hydra.nixos.org/log/sjxvlia041lhzqp3kj5jxgz6lpcks195-delve-1.8.2.drv)
- [gitbatch](https://hydra.nixos.org/log/4nlilz1g02bnl40m4iw637vgx55044nr-gitbatch-0.6.1.drv)
- [go-mtpfs](https://hydra.nixos.org/log/kpir0z9li3sj3a8m5bqpv51zfdnpxhlr-go-mtpfs-1.0.0.drv)
- [gucci](https://hydra.nixos.org/log/nf0f909jldb5jzibi6zbrdbmd47yhf6w-gucci-1.5.4.drv) (runs the top level tests twice)
- [mmake](https://hydra.nixos.org/log/8kqb0cyk27fz1wkj8by2qsi775rjkrhx-mmake-1.4.0.drv)
- [skeema](https://hydra.nixos.org/log/l9bnl2vm3l4n1cvfxa7n69ks1xqj67bs-skeema-1.7.1.drv) (runs the top level tests 8 times)
- [wails](https://hydra.nixos.org/log/fqr7hs5hjb9kicwaq2v3zjjw7ia8c2k1-wails-2.0.0-beta.36.drv)
