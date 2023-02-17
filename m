From: "michaeladler" <michaeladler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman: remove wrapper
Date: Fri, 17 Feb 2023 08:33:07 +0000
Message-ID: <215588.c1434296655@nixpkgs.nixlore.dev>
In-Reply-To: <215588@nixpkgs.nixlore.dev>
References: <215588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215588#issuecomment-1434296655
X-GitHub-Login: michaeladler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to break podman's port-forwarding, e.g.

```
$ podman run --rm -it -p 1337:1337 alpine:latest /bin/sh 
Error: could not find "rootlessport" in one of [/usr/local/libexec/podman /usr/local/lib/podman /usr/libexec/podman /usr/lib/podman /nix/store/iccl4wdqvlcvgv7dqgszbk428fblw0zr-podman-helper-binary-wrapper/bin].  To resolve this error, set the helper_binaries_dir key in the `[engine]` section of containers.conf to the directory containing your helper binaries.
```

EDIT: Indeed, reverting 02f92550441de39d0e42b39b538ac5529714ed41 by @zowoq resolves the issue for me.
