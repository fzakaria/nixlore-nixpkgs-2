From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pipewire-media-session fails to build on master
Date: Sat, 21 Jan 2023 13:15:30 +0000
Message-ID: <211928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211928
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build pipewire-media-session

### Build log
```
FAILED: src/pipewire-media-session.p/stream-endpoint.c.o 
gcc -Isrc/pipewire-media-session.p -Isrc -I../src -I. -I.. -I/nix/store/jdjpqallkk94w5k4jm6dkzhz24m0km9m-dbus-1.14.4-dev/include/dbus-1.0 -I/nix/store/p91pnkakzavwhayi5ckl7lgsc4539bil-dbus-1.14.4-lib/lib/dbus-1.0/include -I/nix/store/cl58r6wgd82vdm7zghl00632vgna1cb8-pipewire-0.3.64-dev/include/pipewire-0.3 -I/nix/store/cl58r6wgd82vdm7zghl00632vgna1cb8-pipewire-0.3.64-dev/includ>
../src/stream-endpoint.c: In function 'create_endpoint':
../src/stream-endpoint.c:422:50: error: 'PW_KEY_NODE_TARGET' undeclared (first use in this function); did you mean 'PW_KEY_NODE_RATE'?
  422 |                 if ((str = spa_dict_lookup(dict, PW_KEY_NODE_TARGET)) != NULL)
      |                                                  ^~~~~~~~~~~~~~~~~~
      |                                                  PW_KEY_NODE_RATE
../src/stream-endpoint.c:422:50: note: each undeclared identifier is reported only once for each function it appears in
ninja: build stopped: subcommand failed.
```
### Additional context
N/A

### Notify maintainers

@jtojnar  @Kranzes

### Metadata
commit 45a7ad746091ea246ddd94231c75a47f0436e490

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211928
