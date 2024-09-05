From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] erlang: cross compile support
Date: Thu, 05 Sep 2024 18:14:19 +0000
Message-ID: <222407.c2332361534@nixpkgs.nixlore.dev>
In-Reply-To: <222407@nixpkgs.nixlore.dev>
References: <222407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222407#issuecomment-2332361534
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And for armv7-hf-multiplatform
```
> nix-build -A pkgsCross.armv7l-hf-multiplatform.beam_minimal.packages.erlang_27
<SNIP>
 GEN    html/index.html
qemu-arm: /nix/store/vwa9v14s5h36zmqk976rfzaaa7npkl4g-erlang-27.0-armv7l-unknown-linux-gnueabihf/lib/erlang/bin/escript: Error mapping file: Operation not permitted
make[5]: *** [/build/source/make/doc.mk:62: html/index.html] Error 255
make[5]: Leaving directory '/build/source/lib/stdlib/doc'
make[4]: *** [/build/source/make/otp_release_targets.mk:41: release_docs] Error 2
make[4]: Leaving directory '/build/source/lib/stdlib/doc'
make[3]: *** [/build/source/make/otp_subdir.mk:29: release_docs] Error 2
make[3]: Leaving directory '/build/source/lib/stdlib'
make[2]: *** [/build/source/make/otp_subdir.mk:29: release_docs] Error 2
make[2]: Leaving directory '/build/source/lib'
make[1]: *** [Makefile:439: release_docs] Error 2
make[1]: Leaving directory '/build/source'
make: *** [Makefile:859: install-docs] Error 2
error: builder for '/nix/store/b1afds9xiqrn5jfxakcn3q3y1lhng0mz-erlang-27.0-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2;
       last 25 log lines:
       > === Entering application stdlib
       > make[4]: Entering directory '/build/source/lib/stdlib/src'
       > make -j24 --jobserver-auth=fifo:/build/GMfifo50229 RELEASE_PATH="/nix/store/vwa9v14s5h36zmqk976rfzaaa7npkl4g-erlang-27.0-armv7l-unknown-linux-gnueabihf/lib/erlang"   release_docs_spec
       > make[5]: Entering directory '/build/source/lib/stdlib/src'
       > make[5]: warning: -j24 forced in submake: resetting jobserver mode.
       > make[5]: Nothing to be done for 'release_docs_spec'.
       > make[5]: Leaving directory '/build/source/lib/stdlib/src'
       > make[4]: Leaving directory '/build/source/lib/stdlib/src'
       > make[4]: Entering directory '/build/source/lib/stdlib/doc'
       > make -j24 --jobserver-auth=fifo:/build/GMfifo50229 RELEASE_PATH="/nix/store/vwa9v14s5h36zmqk976rfzaaa7npkl4g-erlang-27.0-armv7l-unknown-linux-gnueabihf/lib/erlang"   release_docs_spec
       > make[5]: Entering directory '/build/source/lib/stdlib/doc'
       > make[5]: warning: -j24 forced in submake: resetting jobserver mode.
       >  GEN       html/index.html
       > qemu-arm: /nix/store/vwa9v14s5h36zmqk976rfzaaa7npkl4g-erlang-27.0-armv7l-unknown-linux-gnueabihf/lib/erlang/bin/escript: Error mapping file: Operation not permitted
       > make[5]: *** [/build/source/make/doc.mk:62: html/index.html] Error 255
       > make[5]: Leaving directory '/build/source/lib/stdlib/doc'
       > make[4]: *** [/build/source/make/otp_release_targets.mk:41: release_docs] Error 2
       > make[4]: Leaving directory '/build/source/lib/stdlib/doc'
       > make[3]: *** [/build/source/make/otp_subdir.mk:29: release_docs] Error 2
       > make[3]: Leaving directory '/build/source/lib/stdlib'
       > make[2]: *** [/build/source/make/otp_subdir.mk:29: release_docs] Error 2
       > make[2]: Leaving directory '/build/source/lib'
       > make[1]: *** [Makefile:439: release_docs] Error 2
       > make[1]: Leaving directory '/build/source'
       > make: *** [Makefile:859: install-docs] Error 2
       For full logs, run 'nix log /nix/store/b1afds9xiqrn5jfxakcn3q3y1lhng0mz-erlang-27.0-armv7l-unknown-linux-gnueabihf.drv'.
```
