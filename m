From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] Fix several NixOS errors in Hydra evaluation
Date: Wed, 22 Sep 2021 14:30:03 +0000
Message-ID: <138918.c924987028@nixpkgs.nixlore.dev>
In-Reply-To: <138918@nixpkgs.nixlore.dev>
References: <138918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138918#issuecomment-924987028
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After shaving off all unrelated or unavoidable warnings (testing if the warning works), what's left is:
```
# 1. ??
error: attribute 'nixos.tests.installed-tests.recurseForDerivations' is a Boolean, which is not supported
error: attribute 'nixos.tests.kernel-generic.testsForKernel' is a function, which is not supported
error: attribute 'nixos.tests.kernel-generic.testsForLinuxPackages' is a function, which is not supported

# 2. ??
error: value is a function while a set was expected

       at /nix/store/9c5skd55qq227fswpw7h7g6w2srvxzld-source/lib/attrsets.nix:381:46:

          380|   */
          381|   zipAttrsWith = f: sets: zipAttrsWithNames (concatMap attrNames sets) f sets;
             |                                              ^
          382|   /* Like `zipAttrsWith' with `(name: values: values)' as the function.

# 3. nixos/tests/installer.nix
error: Non-EFI boot methods are only supported on i686 / x86_64

# 4. nixos/modules/services/web-servers/trafficserver.nix
error: attempted to realize '/nix/store/cy1bhfwij3labr8lb0d7llwn3kjzpjpx-in.json.drv' during evaluation but 'allow-import-from-derivation' is false
error: attempted to realize '/nix/store/aasc4xnqag4nl4z286v2bc3cf656q85c-in.json.drv' during evaluation but 'allow-import-from-derivation' is false
error: attempted to realize '/nix/store/k7c0c7s1qxb1npwfzhd8d27jllw7iz0a-in.json.drv' during evaluation but 'allow-import-from-derivation' is false
```

1. I'm can't find the source of the error: who's assuming that every output in the test must be a derivation?
2. No idea, way too many references
3. who's trying to build the installer test on non-x86?
4. Is this expected on hydra? I can build `nixos/tests/trafficserver.nix` locally
