From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] freeswitch: 1.10.3 -> 1.10.5
Date: Sun, 20 Sep 2020 12:01:50 +0000
Message-ID: <96987.c695779217@nixpkgs.nixlore.dev>
In-Reply-To: <96987@nixpkgs.nixlore.dev>
References: <96987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96987#issuecomment-695779217
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enabling both libs for darwin allows us to attempt building `freeswitch` which unfortunately fails (in linking some of its tests?), but we're at lease a step closer. 👍 

```
make[4]: Entering directory '/private/tmp/nix-build-freeswitch-1.10.5.drv-0/source/src/mod/endpoints/mod_sofia'
  CC       test/test_sofia_funcs-test_sofia_funcs.o
  CC       libsofiamod_la-mod_sofia.lo
  CC       libsofiamod_la-sofia.lo
  CC       libsofiamod_la-sofia_json_api.lo
  CC       libsofiamod_la-sofia_glue.lo
  CC       libsofiamod_la-sofia_presence.lo
  CC       libsofiamod_la-sofia_reg.lo
  CC       libsofiamod_la-sofia_media.lo
  CC       libsofiamod_la-sip-dig.lo
  CC       libsofiamod_la-rtp.lo
  CCLD     libsofiamod.la
  CCLD     test/test_sofia_funcs
duplicate symbol _sofia_on_destroy in:
    test/test_sofia_funcs-test_sofia_funcs.o
    ./.libs/libsofiamod.a(libsofiamod_la-mod_sofia.o)

...

ld: 16 duplicate symbols for architecture x86_64
```
