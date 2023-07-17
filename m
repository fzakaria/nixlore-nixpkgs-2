From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stage-final-gcc: Cross-compiled libgcc_s.so.1 retains debug info
Date: Mon, 17 Jul 2023 12:32:22 +0000
Message-ID: <243642.c1638040947@nixpkgs.nixlore.dev>
In-Reply-To: <243642@nixpkgs.nixlore.dev>
References: <243642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243642#issuecomment-1638040947
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~I'm now thinking this might just be a symptom of another issue.~~ EDIT: nope, this was dumb, I was comparing a cross compiler with a native ARM compiler.


For example:

```console
$ nix develop -i nixpkgs/45ae0efbbce2aada6d5e8de6ace0c803b08ac9c7#pkgsCross.armv7l-hf-multiplatform.hello
bash-5.2$ command -v $CC
/nix/store/n2yr445hpc1pmdngfzz3c45qhhqxmpfi-armv7l-unknown-linux-gnueabihf-stage-final-gcc-wrapper-12.3.0/bin/armv7l-unknown-linux-gnueabihf-gcc
bash-5.2$ exit

$ nix derivation show /nix/store/n2yr445hpc1pmdngfzz3c45qhhqxmpfi-armv7l-unknown-linux-gnueabihf-stage-final-gcc-wrapper-12.3.0 | jq -r 'keys_unsorted[0]'
/nix/store/x9qp4qs32afjkzisk7qrwccncr9458nd-armv7l-unknown-linux-gnueabihf-stage-final-gcc-wrapper-12.3.0.drv
$ nix derivation show nixpkgs/45ae0efbbce2aada6d5e8de6ace0c803b08ac9c7#pkgsCross.armv7l-hf-multiplatform.gcc | jq -r 'keys_unsorted[0]'
/nix/store/3lr834wkr3mw2zshs9d03f7vcq91ysqk-gcc-wrapper-12.3.0.drv
```
It looks to me like the compiler used by `nix develop` is further down the bootstrapping chain than the final one:
```console
$ nix derivation show /nix/store/3lr834wkr3mw2zshs9d03f7vcq91ysqk-gcc-wrapper-12.3.0.drv | jq '.[].inputDrvs' | grep gcc
  "/nix/store/n3vznslgl5dbin9m627mh3672jvxgk6s-gcc-armv7l-unknown-linux-gnueabihf-12.3.0.drv": [
$ nix derivation show /nix/store/n3vznslgl5dbin9m627mh3672jvxgk6s-gcc-armv7l-unknown-linux-gnueabihf-12.3.0.drv | jq '.[].inputDrvs' | grep x9
  "/nix/store/x9qp4qs32afjkzisk7qrwccncr9458nd-armv7l-unknown-linux-gnueabihf-stage-final-gcc-wrapper-12.3.0.drv": [
```
It's probably OK that this compiler has some extra runtime deps as long as the final one doesn't. Not sure why `nix develop` is picking it though.
