From: "Sciencentistguy" <Sciencentistguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moarvm: fix build on darwin
Date: Sun, 22 May 2022 11:28:56 +0000
Message-ID: <173679.c1133875013@nixpkgs.nixlore.dev>
In-Reply-To: <173679@nixpkgs.nixlore.dev>
References: <173679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173679#issuecomment-1133875013
X-GitHub-Login: Sciencentistguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review pr 173679` failed on aarch64-darwin:
```
$ nix --experimental-features nix-command build --no-link --keep-going -f /Users/jamie/.cache/nixpkgs-review/pr-173679/build.nix
error: builder for '/nix/store/hnhcrrhsw1vnbnd63g715qzva0gqscmz-nqp-2022.03.drv' failed with exit code 2;
       last 10 log lines:
       > +++ Compiling      gen/moar/stage1/QAST.moarvm
       > +++ Generating     gen/moar/stage1/NQPP6QRegex.nqp
       > +++ Compiling  gen/moar/stage1/NQPP6QRegex.moarvm
       > +++ Creating        stage 1 NQP
       > +++ Generating     gen/moar/stage2/nqpmo.nqp
       > +++ Compiling        gen/moar/stage2/nqpmo.moarvm
       > +++ Compiling     gen/moar/stage2/ModuleLoader.moarvm
       > +++ Generating     gen/moar/stage2/NQPCORE.setting
       > +++ Compiling  gen/moar/stage2/NQPCORE.setting.moarvm
       > make: *** [Makefile:499: gen/moar/stage2/NQPCORE.setting.moarvm] Segmentation fault: 11
       For full logs, run 'nix log /nix/store/hnhcrrhsw1vnbnd63g715qzva0gqscmz-nqp-2022.03.drv'.
error: 1 dependencies of derivation '/nix/store/xma0bvj9sbk5ngxzfz2q5r8hychjd6rq-rakudo-2022.03.drv' failed to build
error: 1 dependencies of derivation '/nix/store/ij0l2yjn1nx0c9iymlhrmrkbx2rngc64-zef-0.13.7.drv' failed to build
error: 3 dependencies of derivation '/nix/store/gjbhi1p0ygfqakmqmq8g1kqmcycabnsa-review-shell.drv' failed to build
```

This may just be an issue with my system, as re-running `nixpkgs-review` fixed the problem?
```
4 packages built:
moarvm nqp rakudo zef
```
