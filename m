From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-bad: fix build on Darwin
Date: Wed, 16 Feb 2022 02:26:50 +0000
Message-ID: <160252.c1041028359@nixpkgs.nixlore.dev>
In-Reply-To: <160252@nixpkgs.nixlore.dev>
References: <160252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160252#issuecomment-1041028359
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mobidy failures on aarch64_darwin appear to be due to a build failure in a52dec, which also happens when building from the nixos-unstable brnach.

```
clang -g -O3 -fomit-frame-pointer -o .libs/a52dec a52dec.o getopt.o gettimeofday.o  -L../liba52/.libs -la52 -lm ../libao/libao.a
duplicate symbol '___sputc' in:
    a52dec.o
    getopt.o
duplicate symbol '___darwin_fd_isset' in:
    a52dec.o
    gettimeofday.o
duplicate symbol '___darwin_fd_set' in:
    a52dec.o
    gettimeofday.o
duplicate symbol '___darwin_check_fd_set' in:
    a52dec.o
    gettimeofday.o
duplicate symbol '___darwin_fd_clr' in:
    a52dec.o
    gettimeofday.o
duplicate symbol '___sputc' in:
    a52dec.o
    ../libao/libao.a(audio_out_float.o)
duplicate symbol '___sputc' in:
    a52dec.o
    ../libao/libao.a(audio_out_wav.o)
duplicate symbol '___sputc' in:
    a52dec.o
    ../libao/libao.a(audio_out_aif.o)
duplicate symbol '___sincos' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_signbitl' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isnanl' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isnormall' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isinfl' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isfinitel' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___sincospi' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_signbitf' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___sincosf' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isnanf' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isnormalf' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___sincospif' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isinff' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isfinitef' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_signbitd' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isnand' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isnormald' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isinfd' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___inline_isfinited' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
duplicate symbol '___sputc' in:
    a52dec.o
    ../libao/libao.a(audio_out_peak.o)
ld: 28 duplicate symbols for architecture arm64
clang-11: [0;1;31merror: [0mlinker command failed with exit code 1 (use -v to see invocation)[0m
make[1]: *** [Makefile:210: a52dec] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-a52dec-0.7.4.drv-0/a52dec-0.7.4/src'
make: *** [Makefile:152: all-recursive] Error 1
```
