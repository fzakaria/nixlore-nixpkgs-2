From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 15.0.2 -> 15.1.0
Date: Sat, 25 Jun 2022 14:13:25 +0000
Message-ID: <178651.c1166296249@nixpkgs.nixlore.dev>
In-Reply-To: <178651@nixpkgs.nixlore.dev>
References: <178651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178651#issuecomment-1166296249
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aaand I jumped the gun as the nixos test just failed.

```
mak@build-worker-04:~/nixpkgs (gitlab-15.1.0) $ nix build -f nixos/tests/gitlab.nix 
error: builder for '/nix/store/zw69i4k8h7xicfgj9p4dg0368cc12rri-gitaly-15.1.0.drv' failed with exit code 1;
       last 10 log lines:
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly/smarthttp_services_pb.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly/smarthttp_services_pb.rb'
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly/ssh_pb.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly/ssh_pb.rb'
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly/ssh_services_pb.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly/ssh_services_pb.rb'
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly/transaction_pb.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly/transaction_pb.rb'
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly/transaction_services_pb.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly/transaction_services_pb.rb'
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly/version.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly/version.rb'
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly/wiki_pb.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly/wiki_pb.rb'
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly/wiki_services_pb.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly/wiki_services_pb.rb'
       > '/nix/store/z0xf8892a4pkhagj18l3pis8b342q68i-source/ruby/proto/gitaly.rb' -> '/nix/store/8ddqnjmc505h6lwblgiz8kv19mj89k88-gitaly-15.1.0-ruby/proto/gitaly.rb'
       > mv: cannot stat '/nix/store/crz26bxpafvh9h62xi3nqls6bdv8kbpg-gitaly-15.1.0/bin/gitaly-git2go-v14': No such file or directory
       For full logs, run 'nix log /nix/store/zw69i4k8h7xicfgj9p4dg0368cc12rri-gitaly-15.1.0.drv'.
error: 1 dependencies of derivation '/nix/store/ji93185xrd8v8bninb6ahvjp9g2n4dfl-gitlab-config.drv' failed to build
error: 1 dependencies of derivation '/nix/store/1vibgv7847nyqdlp247x3ckks8d6fzcc-unit-gitaly.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/bnjklfdn2m3wka16p406xni6y10mhxgc-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/p5hhiqs8nifb0b8dyh04yqz3iir2aksq-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/6pxkwf0lphsms2ncv6d2l8bh8p1ym33r-nixos-system-gitlab-22.11pre-git.drv' failed to build
error: 1 dependencies of derivation '/nix/store/3sjxmsqxkz2f9fgnzr8v1x1asq7aqd2q-nixos-vm.drv' failed to build
error: 1 dependencies of derivation '/nix/store/qxhgn3b4r91mcjwnqmbgqyn4fd3y4bdb-nixos-test-driver-gitlab.drv' failed to build
error: 1 dependencies of derivation '/nix/store/br8vvvx1dd30qz1rnwwlqa6whcvacvhh-vm-test-run-gitlab.drv' failed to build
```
