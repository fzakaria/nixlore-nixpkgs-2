From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 13:40:17 +0000
Message-ID: <251687.c1862779284@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1862779284
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've rebased to nixos-unstable (so a bit older than your branch, I want a working cache) and picked up your commits as they were a while ago (they were updated in the 10 minutes I checked this, I'll update again in a while longer)
> 
> Let's keep discussions here, I'll just fetch your branch before reviewing again. I'll give you a bit more time to play with the nginx config too :)



> > The first commit "[Implement basic Nginx configuration for Cryptpad](https://github.com/NixOS/nixpkgs/commit/bf4b1394d227f0a898b10e16445b763337812517)" adds the simplified Nginix config. I've done some additional work that you are free to look at in following commits. Note that I wasn't able to test any of this. I still need to learn how I can quickly try this out on my own server without too much hassle. I can't run the tests on macOS. I'll need to setup a NixOS VM. Maybe I'll try that this afternoon.
> 
> `nix -L build -f . nixosTests.cryptpad` will run a VM so I believe it could work on MacOS but I haven't tried; if that works you can also evaluate `nixosTests.cryptpad.driver` and run `./result/bin/nixos-test-driver --interactive` for further debugging (some example in https://blog.thalheim.io/2023/01/08/how-to-execute-nixos-tests-interactively-for-debugging/ ) But yeah for real tests running in a VM or similar would probably be easier

Thanks! Unfortunately that doesn't work. Still seems to assert running on Linux:
```sh
arrakis:~/code/nixpkgs [martinetd-cryptpad]$ nix -L build -f . nixosTests.cryptpad
error:
       … while evaluating the attribute 'drvPath'

         at /Users/m/code/nixpkgs/lib/customisation.nix:263:7:

          262|     in commonAttrs // {
          263|       drvPath = assert condition; drv.drvPath;
             |       ^
          264|       outPath = assert condition; drv.outPath;

       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: assertion '(stdenv).isLinux' failed

       at /Users/m/code/nixpkgs/pkgs/os-specific/linux/kernel/generic.nix:75:1:

           74|
           75| assert stdenv.isLinux;
             | ^
           76|
```
But that's ok, I'm trying to create a flake for this that I can then import in my infrastructure and test it that way. Taking inspiration from https://github.com/reckenrode/nix-foundryvtt
