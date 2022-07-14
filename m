From: "blackheaven" <blackheaven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes + podman/cri-o: dependency can not be built
Date: Thu, 14 Jul 2022 10:11:46 +0000
Message-ID: <130804.c1184258231@nixpkgs.nixlore.dev>
In-Reply-To: <130804@nixpkgs.nixlore.dev>
References: <130804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130804#issuecomment-1184258231
X-GitHub-Login: blackheaven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm, it does not work (`22.05`, `unstable`), even with docker enabled:

```
trace: warning: in docker image pause: The contents parameter is deprecated. Change to copyToRoot if the contents are designed to be copied to the root filesystem, such as when you use `buildEnv` or similar between contents and your packages. Use copyToRoot = buildEnv { ... }; or similar if you intend to add packages to /bin.
error: builder for '/nix/store/c3bg7v6k78bn88lk6npyww2h05n06p73-etc.drv' failed with exit code 1;
       last 1 log lines:
       > ln: failed to create symbolic link '/nix/store/fyf72gpqs4l6kggai4hnaz58ik8i3xls-etc/etc/cni/net.d/87-podman-bridge.conflist': Permission denied
       For full logs, run 'nix log /nix/store/c3bg7v6k78bn88lk6npyww2h05n06p73-etc.drv'.
error: 1 dependencies of derivation '/nix/store/jz0qpxys1l8797s2v6jncbx1nmjgyccd-nixos-system-looping-22.11.20220708.b39924f.drv' failed to build
```
