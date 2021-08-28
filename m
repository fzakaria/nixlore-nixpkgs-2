From: "matthias-t" <matthias-t@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] psst: init at 318e069
Date: Sat, 28 Aug 2021 08:22:18 +0000
Message-ID: <134921.c907592929@nixpkgs.nixlore.dev>
In-Reply-To: <134921@nixpkgs.nixlore.dev>
References: <134921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134921#issuecomment-907592929
X-GitHub-Login: matthias-t
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, OfBorg runs into [the same](https://logs.nix.ci/?key=nixos/nixpkgs.134921&attempt_id=33707804-a0a7-4de8-bbdc-eec9590ba20a). That's odd, for me the fetcher seems to have succeeded:

`nix-build -A psst`
<pre lang="console">
these derivations will be built:
  /nix/store/0v062f8dszz1m7hhm6r0ln5wys1x2g09-psst-unstable-2021-08-19.drv
building '/nix/store/0v062f8dszz1m7hhm6r0ln5wys1x2g09-psst-unstable-2021-08-19.drv'...
unpacking sources
unpacking source archive /nix/store/487dnkc4zgxzqy26pz022yv9ac0dq294-source
source root is source
Executing cargoSetupPostUnpackHook
unpacking source archive /nix/store/mp39hnipp70i4l9avbdzasby2hlkby0j-psst-unstable-2021-08-19-vendor.tar.gz
Finished cargoSetupPostUnpackHook
patching sources
Executing cargoSetupPostPatchHook
Validating consistency between /build/source//Cargo.lock and /build/psst-unstable-2021-08-19-vendor.tar.gz/Cargo.lock
Finished cargoSetupPostPatchHook
configuring
building
Executing cargoBuildHook
++ env CC_x86_64-unknown-linux-gnu=/nix/store/4xs1xyj8728yvh9y5v6ji819kwgfy2fv-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/4xs1xyj8728yvh9y5v6ji819kwgfy2fv-gcc-wrapper-10.3.0/bin/c++ CC_x86_64-unknown-linux-gnu=/nix/store/4xs1xyj8728yvh9y5v6ji819kwgfy2fv-gcc-wrapper-10.3.0/bin/cc CXX_x86_64-unknown-linux-gnu=/nix/store/4xs1xyj8728yvh9y5v6ji819kwgfy2fv-gcc-wrapper-10.3.0/bin/c++ cargo build -j 4 --target x86_64-unknown-linux-gnu --frozen --release
   Compiling proc-macro2 v1.0.28
   Compiling unicode-xid v0.2.2
   Compiling syn v1.0.74
   Compiling serde v1.0.127
   Compiling serde_derive v1.0.127
[...]
</pre>
```console
$ nix-store -qR /nix/store/0v062f8dszz1m7hhm6r0ln5wys1x2g09-psst-unstable-2021-08-19.drv
[...]
/nix/store/1270kx4q69baf21zagcdsjksc402rfjz-psst-unstable-2021-08-19-vendor.tar.gz.drv
[...]
```
```console
$ nix-store -q /nix/store/1270kx4q69baf21zagcdsjksc402rfjz-psst-unstable-2021-08-19-vendor.tar.gz.drv
/nix/store/mp39hnipp70i4l9avbdzasby2hlkby0j-psst-unstable-2021-08-19-vendor.tar.gz
```
