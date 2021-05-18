From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests.trivial is always a changed path
Date: Tue, 18 May 2021 19:34:57 +0000
Message-ID: <123572.c843486220@nixpkgs.nixlore.dev>
In-Reply-To: <123572@nixpkgs.nixlore.dev>
References: <123572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123572#issuecomment-843486220
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Steps to reproduce:
```
# nix-instantiate https://github.com/NixOS/nixpkgs/archive/de8dbb21fbf740927ad2888bac59215a92a64ee0.tar.gz -A tests.trivial
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/3kllg4j6rxjbsd4fdii7cg143wm5x8bq-vm-test-run-nixpkgs-trivial-builders.drv
# nix-instantiate https://github.com/NixOS/nixpkgs/archive/56f0c92fadf0aa839ecc75db738d2e1f3ffb1e14.tar.gz -A tests.trivial
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/3737mgd1drcid4va2df3cs8w0rdqdi73-vm-test-run-nixpkgs-trivial-builders.drv
# nix-diff /nix/store/3kllg4j6rxjbsd4fdii7cg143wm5x8bq-vm-test-run-nixpkgs-trivial-builders.drv /nix/store/3737mgd1drcid4va2df3cs8w0rdqdi73-vm-test-run-nixpkgs-trivial-builders.drv
- /nix/store/3kllg4j6rxjbsd4fdii7cg143wm5x8bq-vm-test-run-nixpkgs-trivial-builders.drv:{out}
+ /nix/store/3737mgd1drcid4va2df3cs8w0rdqdi73-vm-test-run-nixpkgs-trivial-builders.drv:{out}
• The input derivation named `nixos-test-driver-nixpkgs-trivial-builders` differs
  - /nix/store/qwdqd88wrr3irnrihxmn69l4x6m29nfm-nixos-test-driver-nixpkgs-trivial-builders.drv:{out}
  + /nix/store/r81nhqj6rai1m1qs4flw04f54djwj455-nixos-test-driver-nixpkgs-trivial-builders.drv:{out}
  • The input source named `source` differs
  • The environments do not match:
      testScript=''
      machine.succeed("""
        cd /nix/store/qgfcfww929y9s5527xixhlhfs4xxbwxr-source/nix/store/6sr5a0lgaqgp94vava5g6dh85ghjn3h0-source
        ./pkgs/build-support/trivial-builders/test.sh 2>/dev/console
      """)
      
  ''
• Skipping environment comparison
```
