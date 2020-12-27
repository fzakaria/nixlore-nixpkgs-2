From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: 0.7.4 -> 0.7.5
Date: Sun, 27 Dec 2020 12:04:39 +0000
Message-ID: <107705.c751459701@nixpkgs.nixlore.dev>
In-Reply-To: <107705@nixpkgs.nixlore.dev>
References: <107705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107705#issuecomment-751459701
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 107705` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- disnix
- dydisnix
- nix-update
- nixFlakes (nixUnstable)
- nixpkgs-review

  1 package built:

- lowdown

Probably a sandbox issue
```
    this derivation will be built:
      /private/tmp/nix-build-nix-2.4pre20201201_5a6ddb3.drv-0/nix-test/user-envs/store/0kdjir4fg6qaxfz4mpn9qymvdmzlxysk-foo-1.0.drv
    building '/private/tmp/nix-build-nix-2.4pre20201201_5a6ddb3.drv-0/nix-test/user-envs/store/0kdjir4fg6qaxfz4mpn9qymvdmzlxysk-foo-1.0.drv'...
    building '/private/tmp/nix-build-nix-2.4pre20201201_5a6ddb3.drv-0/nix-test/user-envs/store/p988qpmdy34dkxyr00kg213dkfy2npy2-user-environment.drv'...
    ++ nix-env -q '*'
    ++ wc -l
    + test 1 -eq 1
    + nix-env -q '*'
    + grep -q foo-1.0
    ++ /private/tmp/nix-build-nix-2.4pre20201201_5a6ddb3.drv-0/nix-test/user-envs/var/nix/profiles/test/bin/foo
    + test foo-1.0 = foo-1.0
    + nix-env -qc '*'
    + grep -q '< 2.0'
    + nix-env -qac '*'
    + grep -q '> 1.0'
    ++ nix-env -qab
    ++ wc -l
    + '[' 1 -eq 1 ']'
    + nix-env -qas
    + grep -q 'IP-  foo-1.0'
    + nix-env -qas
    + grep -q -- '---  bar-0.1'
    + nix-env --set-flag active false foo
    setting flag on 'foo-1.0'
    building '/private/tmp/nix-build-nix-2.4pre20201201_5a6ddb3.drv-0/nix-test/user-envs/store/8barkd4bfzwc6sl360xfzqjpxjxr1329-user-environment.drv'...
    + '[' -e /private/tmp/nix-build-nix-2.4pre20201201_5a6ddb3.drv-0/nix-test/user-envs/var/nix/profiles/test/bin/foo ']'
    + nix-env --set-flag active true foo
    setting flag on 'foo-1.0'
    error: --- EndOfFile --- nix-env
    unexpected EOF reading a line
make: *** [mk/lib.mk:111: tests/user-envs.sh.test] Error 1
make: *** Waiting for unfinished jobs....
ran test tests/lang.sh... [PASS]
ran test tests/gc-auto.sh... [PASS]
builder for '/nix/store/z9q7b3lj7nh5bl96507aa58cy7gya0rj-nix-2.4pre20201201_5a6ddb3.drv' failed with exit code 2
cannot build derivation '/nix/store/dkabg8anyc9xswmisxbccw5wc4mvh0j3-disnix-0.10.drv': 1 dependencies couldn't be built
error: build of '/nix/store/dkabg8anyc9xswmisxbccw5wc4mvh0j3-disnix-0.10.drv' failed
```
