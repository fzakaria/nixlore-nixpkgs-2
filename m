From: "nxg" <nxg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pwsafe: extend to Darwin platform
Date: Tue, 08 Feb 2022 23:57:59 +0000
Message-ID: <158727.c1033180910@nixpkgs.nixlore.dev>
In-Reply-To: <158727@nixpkgs.nixlore.dev>
References: <158727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158727#issuecomment-1033180910
X-GitHub-Login: nxg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't _think_ this works, but I'm not at all sure I'm doing the right thing...

    % nix-channel --update
    unpacking channels...
    created 1 symlinks in user environment
    % nix-env -qa --drv-path --out-path pwsafe
    pwsafe-1.14.0  /nix/store/bwa32mb3db6ikdxya7z1f38xz7hbcyav-pwsafe-1.14.0.drv  /nix/store/ba1i9v1mnmf6s3qzpqdmb0agkvvymq7a-pwsafe-1.14.0
    % nix-shell -p pwsafe
    these derivations will be built:
      /nix/store/nd33a5kzpr3j6fxk22b95p7jnvyg2h18-wxwidgets-3.0.5.drv
      /nix/store/bwa32mb3db6ikdxya7z1f38xz7hbcyav-pwsafe-1.14.0.drv
    these paths will be fetched (5.14 MiB download, 32.73 MiB unpacked):
      /nix/store/2826q8vlldv59hcllxr75wjkbmbpjlli-libGL-1.4.0
      /nix/store/66yxgp673p3pz2mnh8rfwwgwg9831ac9-mesa-21.3.5-drivers
      /nix/store/6wrgi1cbazbr5cyc8hwac58pk9jm8hhh-mesa-21.3.5-dev
      /nix/store/b5zsafzr5nrgw7asr1xwhihc0hr5a8pf-qrencode-4.1.1-bin
      /nix/store/g4r29y89hx86rla7nnbr655n20vdj3fk-libGL-1.4.0-dev
      /nix/store/h9g1hl37cjf8if28icq8qfjqrcs2b4h9-glu-9.0.2-dev
      /nix/store/id5khcw2q9mhdirklciy0xhz4a8fvlhf-qrencode-4.1.1-dev
      /nix/store/jsmn3b3ifc9qdfwmwwygk5gl2138cxsz-mesa-21.3.5
      /nix/store/k4mb7b2vaxi9nzcdldmv0vns6d7i2rn7-glu-9.0.2
      /nix/store/l9s25vzy0ycv5gpwd9gp8pqqz4vvppqj-qrencode-4.1.1
      /nix/store/n2llvwal5wfwm3spdgiw05ld7wh717l1-gst-plugins-base-1.18.5-dev
      /nix/store/vvgykbdb6p6yj01lk1n3gdsqw40h2vj0-gst-plugins-base-1.18.5
    copying path '/nix/store/l9s25vzy0ycv5gpwd9gp8pqqz4vvppqj-qrencode-4.1.1' from 'https://cache.nixos.org'...
    copying path '/nix/store/vvgykbdb6p6yj01lk1n3gdsqw40h2vj0-gst-plugins-base-1.18.5' from 'https://cache.nixos.org'...
    [...]
    clang++ -mmacosx-version-min=10.7 -c -o htmldll_helpdlg.o  -D__WXOSX_COCOA__      -DWXBUILDING      -I./src/regex  -DWXUSINGDLL -DWXMAKINGDLL_HTML -dynamic -fPIC -DPIC -Wall -Wundef -Wunused-parameter -Wno-ctor-dtor-privacy -Woverloaded-virtual -Wno-deprecated-declarations -D_FILE_OFFSET_BITS=64 -I/private/tmp/nix-build-wxwidgets-3.0.5.drv-0/source/lib/wx/include/osx_cocoa-unicode-3.0 -I./include -D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=1 -O2 -fno-strict-aliasing -fno-common -fvisibility=hidden -fvisibility-inlines-hidden ./src/html/helpdlg.cpp
    ./src/osx/cocoa/mediactrl.mm:470:9: fatal error: 'AVFoundation/AVFoundation.h' file not found
    #import <AVFoundation/AVFoundation.h>
            ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1 error generated.
    make: *** [Makefile:39581: mediadll_osx_cocoa_mediactrl.o] Error 1
    make: *** Waiting for unfinished jobs....
    builder for '/nix/store/nd33a5kzpr3j6fxk22b95p7jnvyg2h18-wxwidgets-3.0.5.drv' failed with exit code 2
    cannot build derivation '/nix/store/bwa32mb3db6ikdxya7z1f38xz7hbcyav-pwsafe-1.14.0.drv': 1 dependencies couldn't be built
    error: build of '/nix/store/bwa32mb3db6ikdxya7z1f38xz7hbcyav-pwsafe-1.14.0.drv' failed
    %

I'm rather confused that the version of the `pwsafe` derivation appears to have gone from 3.53 to 1.14.0.  Am I doing something terribly wrong? (I confess that my usage of Nix is largely voodoo, rather than the result of deep understanding!)

    % nix search -u nixpkgs.pwsafe
    * nixpkgs.pwsafe (pwsafe-1.14.0)
      A password database utility

This is on `Darwin jellicle.home 20.6.0 Darwin Kernel Version 20.6.0: Mon Aug 30 06:12:21 PDT 2021; root:xnu-7195.141.6~3/RELEASE_X86_64 x86_64` (ie, macOS 11.6).  Tomorrow I should be able to try also on 12.1 on M1.
