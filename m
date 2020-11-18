From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gst-plugins-bad fails to build (blocks nixos-unstable)
Date: Wed, 18 Nov 2020 13:25:04 +0000
Message-ID: <104162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104162
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
gst-plugins-bad fails to build on master

**To Reproduce**
Build master (7e25b7113271cf80eb0f950da2e1aa7b382eb268).

**Expected behavior**
It builds.

**Additional context**
```
error: --- Error ---------------------------------------------------------------------------------------------------------------- nix
builder for '/nix/store/6ml2yqk6brk3fshsp3ydc3r09jbi62iv-gst-plugins-bad-1.18.0.drv' failed with exit code 1; last 10 log lines:
  cc1: warning: /nix/store/09mb2gnykzqp369f9jq6dp6dkca9dk9s-rtmpdump-2019-03-30/include: No such file or directory [-Wmissing-include-dirs]
  [800/1008] Compiling C object ext/spandsp/libgstspandsp.so.p/gstspanplc.c.oson because command contains newlines, to capture output)
  FAILED: ext/spandsp/libgstspandsp.so.p/gstspanplc.c.o 
  gcc -Iext/spandsp/libgstspandsp.so.p -Iext/spandsp -I../ext/spandsp -I. -I.. -I/nix/store/hap0645fi59ch3xzsaxwhci12lhf8mli-gst-plugins-base-1.18.0-dev/include/gstreamer-1.0 -I/nix/store/np39z34vyzjfm6w67x2yw4fpsw27s5yj-gstreamer-1.18.0-dev/include/gstreamer-1.0 -I/nix/store/k0hqxfw4r08c0gk10a1g1sdy371xjhyd-glib-2.66.2-dev/include -I/nix/store/k0hqxfw4r08c0gk10a1g1sdy371xjhyd-glib-2.66.2-dev/include/glib-2.0 -I/nix/store/jckkjnmp03266z8yfw403wnzbwkn4hpk-glib-2.66.2/lib/glib-2.0/include -I/nix/store/ary678h9za0pvznv263ff9q4xyfda9cy-spandsp-3.0.0-dev/include -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -fvisibility=hidden -fno-strict-aliasing -Wmissing-prototypes -Wdeclaration-after-statement -Wold-style-definition -Wmissing-declarations -Wredundant-decls -Wwrite-strings -Wformat -Wformat-security -Winit-self -Wmissing-include-dirs -Waddress -Wno-multichar -Wvla -Wpointer-arith -fPIC -DHAVE_CONFIG_H -MD -MQ ext/spandsp/libgstspandsp.so.p/gstspanplc.c.o -MF ext/spandsp/libgstspandsp.so.p/gstspanplc.c.o.d -o ext/spandsp/libgstspandsp.so.p/gstspanplc.c.o -c ../ext/spandsp/gstspanplc.c
  ../ext/spandsp/gstspanplc.c: In function 'gst_span_plc_create_stats':
  ../ext/spandsp/gstspanplc.c:87:45: error: dereferencing pointer to incomplete type 'plc_state_t' {aka 'struct plc_state_s'}
     87 |         "pitch", G_TYPE_INT, self->plc_state->pitch,
        |                                             ^~
  [807/1008] Generating gstsrtp-enumtypes.c with a custom command (wrapped by meson because command contains newlines, to capture output)
  ninja: build stopped: subcommand failed.
```
**Notify maintainers**

**Metadata**
(I'm using flakes so this is mostly invalid)
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.0-rc2, NixOS, 21.03.19700101.dirty (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20201102_550e11f`
 - channels(root): `""`
 - channels(moritz): `"nixos-21.03pre250162.34ad166a830"`
 - nixpkgs: `/nix/store/1vl4id4x1nlxkf942nzkvl40azp5msjq-source`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/104162
