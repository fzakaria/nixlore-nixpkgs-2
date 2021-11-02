From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nix: 2.3.16 -> 2.4
Date: Tue, 02 Nov 2021 18:49:23 +0000
Message-ID: <144197.c958048356@nixpkgs.nixlore.dev>
In-Reply-To: <144197@nixpkgs.nixlore.dev>
References: <144197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144197#issuecomment-958048356
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Result of `nixpkgs-review pr 144197` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)
> > 41 packages failed to build:
> > 1 package built:
> 
> Sheesh, we're going to need someone with Darwin systems to debug these builds

Nix 2.4 failed to build. I ran it again, and it seems to have built. Not sure what caused the first failure (see below). It’s almost done building. The x86_64-darwin machine is an older iMac, so it’s taking a little while to finish.

    + nix-build check.nix -A nondeterministic --no-out-link --repeat 1
    + status=1
    + '[' 1 = 1 ']'
    + grep 'differs from previous round' /private/tmp/nix-build-nix-2.4.drv-0/nix-test/tests/check/log
    error: output '/private/tmp/nix-build-nix-2.4.drv-0/nix-test/tests/check/store/j9w6h2d1m7bi3nbq1fbh9q3ljaa7fqsq-nondeterministic' of '/private/tmp/nix-build-nix-2.4.drv-0/nix-test/tests/check/store/cgx8d7wrb7dcr6pbc8k273v8bxvf8zwk-nondeterministic.drv' differs from previous round
    ++ nix-build check.nix -A fetchurl --no-out-link
    this derivation will be built:
      /private/tmp/nix-build-nix-2.4.drv-0/nix-test/tests/check/store/05j95s7lp2xqj2fnszhss1j8bfcjqksf-eval-okay-xml.exp.xml.drv
    building '/private/tmp/nix-build-nix-2.4.drv-0/nix-test/tests/check/store/05j95s7lp2xqj2fnszhss1j8bfcjqksf-eval-okay-xml.exp.xml.drv'...
    + path=/private/tmp/nix-build-nix-2.4.drv-0/nix-test/tests/check/store/xwww5x9m1y16mzwnm103aq0ii8bfkf50-eval-okay-xml.exp.xml
    + chmod +w /private/tmp/nix-build-nix-2.4.drv-0/nix-test/tests/check/store/xwww5x9m1y16mzwnm103aq0ii8bfkf50-eval-okay-xml.exp.xml
    + echo foo
    + chmod -w /private/tmp/nix-build-nix-2.4.drv-0/nix-test/tests/check/store/xwww5x9m1y16mzwnm103aq0ii8bfkf50-eval-okay-xml.exp.xml
    + nix-build check.nix -A fetchurl --no-out-link --check
    error: unexpected EOF reading a line
