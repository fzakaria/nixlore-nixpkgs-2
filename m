From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `legacyPackages.x86_64-linux.pkgsCross.raspberryPi.tailscale` fails to build (go-1.18.2 fails, even though it builds in other situations?)
Date: Wed, 25 May 2022 18:00:56 +0000
Message-ID: <174569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/174569
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

This is from nixos-unstable current. I don't really understand what's up. Go builds, but not when used by `tailscale`:
```
nix build .\#legacyPackages.x86_64-linux.pkgsCross.raspberryPi.go_1_18
=> success
```


```
nix build .\#legacyPackages.x86_64-linux.pkgsCross.raspberryPi.tailscale
=> starts building go-1.18.2 (again??)
=> fails
```

So, I'm curious what piece I'm missing, and why it seems like Go *does* cross-build, but just not the way the tailscale package uses it?

full log: https://gist.github.com/colemickens/151301e1a39b315d4930d2e34cce5173

snippet:

```
warning: Git tree '/home/cole/code/nixpkgs/cmpkgs' is dirty
building '/nix/store/bmhdnyvac8w8xpd2dfmqpzfms1m36f07-go-1.18.2.drv'...
error: builder for '/nix/store/bmhdnyvac8w8xpd2dfmqpzfms1m36f07-go-1.18.2.drv' failed with exit code 2;
       last 10 log lines:
       > Building Go toolchain1 using /nix/store/xmyr6x9bd3brnn01am6caw8m3m3js8c9-go-bootstrap/share/go.
       > Building Go bootstrap cmd/go (go_bootstrap) using Go toolchain1.
       > Building Go toolchain2 using go_bootstrap and Go toolchain1.
       > Building Go toolchain3 using go_bootstrap and Go toolchain2.
       > Building packages and commands for host, linux/amd64.
       > Building packages and commands for target, linux/arm.
       > # runtime/cgo
       > /nix/store/bvy2z17rzlvkx2sj7fy99ajm853yv898-glibc-2.34-210/lib/libpthread.so: file not recognized: file format not recognized
       > collect2: error: ld returned 1 exit status
       > go tool dist: FAILED: /build/go/pkg/tool/linux_amd64/go_bootstrap install -gcflags=all= -ldflags=all= std cmd: exit status 2
       For full logs, run 'nix log /nix/store/bmhdnyvac8w8xpd2dfmqpzfms1m36f07-go-1.18.2.drv'.
error: 1 dependencies of derivation '/nix/store/2g3dccqpny7fjnfgxg7wg9x0d3i6rn45-tailscale-armv6l-unknown-linux-gnueabihf-1.24.2.drv' failed to build

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/174569
