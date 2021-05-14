From: "joedevivo" <joedevivo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ErlangR24: init at 24.0
Date: Fri, 14 May 2021 04:46:44 +0000
Message-ID: <122723.c841002805@nixpkgs.nixlore.dev>
In-Reply-To: <122723@nixpkgs.nixlore.dev>
References: <122723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122723#issuecomment-841002805
X-GitHub-Login: joedevivo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's what I've figured out so far.

If I delete the line `   ++ [ "--with-ssl-incl=${lib.getDev opensslPackage}" ] # This flag was introduced in R24` from `interpreters/erlang/generic-builder.nix` I can get 23.3.2 building again. 

When I check out your branch, it attempts to build 23.3.4, and throws the same error around hipe 

```
=== Entering application hipe
make[3]: Entering directory '/private/tmp/nix-build-erlang-23.3.4.drv-0/source/lib/hipe/rtl'
 ERLC   ../ebin/hipe_rtl_liveness.beam
 GEN    hipe_literals.hrl
make[4]: Entering directory '/private/tmp/nix-build-erlang-23.3.4.drv-0/source/lib/hipe/main'
 ERLC   ../ebin/hipe_rtl_cleanup_const.beam
 ERLC   ../ebin/hipe_rtl_binary.beam
 ERLC   ../ebin/hipe_rtl_verify_gcsafe.beam
 ERLC   ../ebin/hipe_rtl_binary_match.beam
 ERLC   ../ebin/hipe_rtl_arch.beam
 ERLC   ../ebin/hipe_tagscheme.beam
 ERLC   ../ebin/hipe_rtl_symbolic.beam
../flow/liveness.inc:46: can't find include file "../main/hipe.hrl"
make[3]: *** [/private/tmp/nix-build-erlang-23.3.4.drv-0/source/make/x86_64-apple-darwin20.4.0/otp.mk:137: ../ebin/hipe_rtl_liveness.beam] Error 1
make[3]: *** Waiting for unfinished jobs....
 VSN    hipe.hrl
make[4]: Leaving directory '/private/tmp/nix-build-erlang-23.3.4.drv-0/source/lib/hipe/main'
make[3]: Leaving directory '/private/tmp/nix-build-erlang-23.3.4.drv-0/source/lib/hipe/rtl'
make[2]: *** [/private/tmp/nix-build-erlang-23.3.4.drv-0/source/make/otp_subdir.mk:29: opt] Error 2
make[2]: Leaving directory '/private/tmp/nix-build-erlang-23.3.4.drv-0/source/lib/hipe'
make[1]: *** [/private/tmp/nix-build-erlang-23.3.4.drv-0/source/make/otp_subdir.mk:29: opt] Error 2
make[1]: Leaving directory '/private/tmp/nix-build-erlang-23.3.4.drv-0/source/lib'
make: *** [Makefile:607: secondary_bootstrap_build] Error 2
```

These builds are long, so this is all I'll have for you tonight, but let me know if there's anything you want me to try in the morning.
