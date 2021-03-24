From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koka: init at 2.1.1
Date: Wed, 24 Mar 2021 07:02:51 +0000
Message-ID: <117447.c805555993@nixpkgs.nixlore.dev>
In-Reply-To: <117447@nixpkgs.nixlore.dev>
References: <117447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117447#issuecomment-805555993
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind, that was in my overlay, in this PR everything seems to be fine:

```ShellSession
$ nix build .#koka && ./result/bin/koka /tmp/koka/samples/basic/caesar.kk 
compile: /tmp/koka/samples/basic/caesar.kk
loading: std/core
loading: std/core/types
loading: std/core/hnd
compile: /nix/store/pyv9j1cr8ii8xvgkvdfnzr92q16dz315-koka-2.1.1/share/koka/v2.1.1/lib/std/num/double.kk
compile: /nix/store/pyv9j1cr8ii8xvgkvdfnzr92q16dz315-koka-2.1.1/share/koka/v2.1.1/lib/std/text/parse.kk
check  : std/text/parse
compile: /nix/store/pyv9j1cr8ii8xvgkvdfnzr92q16dz315-koka-2.1.1/share/koka/v2.1.1/lib/std/num/int32.kk
check  : std/num/int32
check  : std/num/double
check  : tmp/koka/samples/basic/caesar
linking: tmp_koka_samples_basic_caesar
ld: warning: -sdk_version and -platform_version are not compatible, ignoring -sdk_version
created: out/v2.1.1/clang-debug/tmp_koka_samples_basic_caesar
 
plain  : Koka is a well-typed language
encoded: Krnd lv d zhoo-wbshg odqjxdjh
cracked: Koka is a well-typed language
```
