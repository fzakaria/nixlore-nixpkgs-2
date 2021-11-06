From: "HenkKalkwater" <HenkKalkwater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixops doesn't build
Date: Sat, 06 Nov 2021 13:03:46 +0000
Message-ID: <138584.c962448702@nixpkgs.nixlore.dev>
In-Reply-To: <138584@nixpkgs.nixlore.dev>
References: <138584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138584#issuecomment-962448702
X-GitHub-Login: HenkKalkwater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me, at commit b67e752c29f18a0ca5534a07661366d6a2c2e649 (latest `nixos-unstable` release) and at commit 89ec09c85893fa1c9169aa14509e19e697871f20 (latest in the `staging-next` branch), nixops is still broken, but this time because `filelock-3.3.0` is not supported for interpreter `python2.7`. It once again seems to be a problem 

```
error: while evaluating the attribute 'buildInputs' of the derivation 'nixops-env' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'buildInputs' of the derivation 'nixops-1.7' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-boto-2.49.0' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-requests-2.26.0' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'propagatedBuildInputs' of the derivation 'python2.7-urllib3-1.26.2' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'dev.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-cryptography-3.3.2' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-hypothesis-4.57.1' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating the attribute 'out.outPath' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:157:13:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python2.7-pytest-xdist-1.34.0' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/stdenv/generic/make-derivation.nix:205:7:
while evaluating 'getOutput' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/attrsets.nix:489:23, called from undefined position:
while evaluating 'callPackageWith' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:117:35, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/top-level/python-packages.nix:2666:14:
while evaluating 'makeOverridable' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:67:24, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:121:8:
while evaluating anonymous function at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/development/python-modules/filelock/default.nix:1:1, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:69:16:
while evaluating 'makeOverridablePythonPackage' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/top-level/python-packages.nix:32:37, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/development/python-modules/filelock/default.nix:9:1:
while evaluating 'makeOverridable' at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:67:24, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/top-level/python-packages.nix:34:12:
while evaluating anonymous function at /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/pkgs/development/interpreters/python/mk-python-derivation.nix:30:1, called from /nix/store/gw5fin8kbdn165ybp0ywkqi5jnxi0kr3-source/lib/customisation.nix:69:16:
filelock-3.3.0 not supported for interpreter python2.7
```

As far as I can see, `filelock` dropped Python 2 support since release 3.3.0 (nixpkgs commit e7c94d7f48c2b30c284b11e780bf4b7d196087d0) and later this has been enforced within nixpkgs at commit 877cca04d1f8fb6081808fff16b2d50352a4f6fe. And `filelock` is an indirect dependency of `requests`.

I'm not sure if I should create a separate issue for this or if this issue can be reused.
