From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixUnstable: pre20200721_ff314f1 -> pre20200829_f156513
Date: Tue, 18 Aug 2020 13:16:26 +0000
Message-ID: <95742.c675472428@nixpkgs.nixlore.dev>
In-Reply-To: <95742@nixpkgs.nixlore.dev>
References: <95742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95742#issuecomment-675472428
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests seem broken btw:
```
nix> ran test tests/recursive.sh... [FAIL]
nix> common.sh: line 94: unshare: command not found
nix> ++ uname
nix> + [[ Linux != Linux ]]
nix> + clearStore
nix> + echo 'clearing store...'
nix> clearing store...
nix> + chmod -R +w /build/nix-test/recursive/store
nix> + rm -rf /build/nix-test/recursive/store
nix> + mkdir /build/nix-test/recursive/store
nix> + rm -rf /build/nix-test/recursive/var/nix
nix> + mkdir /build/nix-test/recursive/var/nix
nix> + nix-store --init
nix> + clearProfiles
nix> + profiles=/build/nix-test/recursive/var/nix/profiles
nix> + rm -rf /build/nix-test/recursive/var/nix/profiles
nix> + rm -f /build/nix-test/recursive/result
nix> ++ nix add-to-store ./recursive.sh
nix> warning: you don't have Internet access; disabling some network-dependent features
nix> + export unreachable=/build/nix-test/recursive/store/g930n38jva165vwd1n36aqjs6im47f31-recursive.sh
nix> + unreachable=/build/nix-test/recursive/store/g930n38jva165vwd1n36aqjs6im47f31-recursive.sh
nix> + nix --experimental-features 'nix-command recursive-nix' build -o /build/nix-test/recursive/result -L --impure --expr '
nix> with import ./config.nix;
nix> with import <nix/config.nix>;
nix> mkDerivation {
nix> name = "recursive";
nix> dummy = builtins.toFile "dummy" "bla bla";
nix> SHELL = shell;
nix> # Note: this is a string without context.
nix> unreachable = builtins.getEnv "unreachable";
nix> requiredSystemFeatures = [ "recursive-nix" ];
nix> buildCommand = '\'''\''
nix> mkdir $out
nix> PATH=${nixBinDir}:$PATH
nix> opts="--experimental-features nix-command"
nix> # Check that we can query/build paths in our input closure.
nix> nix $opts path-info $dummy
nix> nix $opts build $dummy
nix> # Make sure we cannot query/build paths not in out input closure.
nix> [[ -e $unreachable ]]
nix> (! nix $opts path-info $unreachable)
nix> (! nix $opts build $unreachable)
nix> # Add something to the store.
nix> echo foobar > foobar
nix> foobar=$(nix $opts add-to-store ./foobar)
nix> nix $opts path-info $foobar
nix> nix $opts build $foobar
nix> # Add it to our closure.
nix> ln -s $foobar $out/foobar
nix> [[ $(nix $opts path-info --all | wc -l) -eq 3 ]]
nix> # Build a derivation.
nix> nix $opts build -L --impure --expr '\''
nix> derivation {
nix> name = "inner1";
nix> builder = builtins.getEnv "SHELL";
nix> system = builtins.getEnv "system";
nix> fnord = builtins.toFile "fnord" "fnord";
nix> args = [ "-c" "echo $fnord blaat > $out" ];
nix> }
nix> '\''
nix> [[ $(nix $opts path-info --json ./result) =~ fnord ]]
nix> ln -s $(nix $opts path-info ./result) $out/inner1
nix> '\'''\'';
nix> }
nix> '
nix> warning: you don't have Internet access; disabling some network-dependent features
nix> recursive> warning: you don't have Internet access; disabling some network-dependent features
nix> recursive> /build/nix-test/recursive/store/bxgxg5zcfy4l291y9x943qg0p6ylrs65-dummy
nix> 2 operations
nix> recursive> warning: you don't have Internet access; disabling some network-dependent features
nix> 4 operations
nix> recursive> warning: you don't have Internet access; disabling some network-dependent features
nix> 2 operations
nix> recursive> error: --- InvalidPath --- nix
nix> recursive> path '/build/nix-test/recursive/store/g930n38jva165vwd1n36aqjs6im47f31-recursive.sh' is not valid
nix> recursive> warning: you don't have Internet access; disabling some network-dependent features
nix> 2 operations
nix> recursive> error: --- Error --- nix
nix> recursive> error: --- InvalidPath --- nix
nix> recursive> cannot build unknown path '/build/nix-test/recursive/store/g930n38jva165vwd1n36aqjs6im47f31-recursive.sh' in recursive Nix
nix> recursive> warning: you don't have Internet access; disabling some network-dependent features
nix> 2 operations
nix> recursive> error: --- Error --- nix
nix> recursive> error: --- Error --- nix
nix> recursive> invalid operation 120
nix> error: --- Error --- nix
nix> builder for '/build/nix-test/recursive/store/a3kzhq1bri96pviigkqfa4rw9n4v8sni-recursive.drv' failed with exit code 1

```
