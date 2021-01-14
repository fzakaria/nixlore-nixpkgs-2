From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python on Darwin: pyobj tracking issue
Date: Thu, 14 Jan 2021 18:46:22 +0000
Message-ID: <105156.c760395695@nixpkgs.nixlore.dev>
In-Reply-To: <105156@nixpkgs.nixlore.dev>
References: <105156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105156#issuecomment-760395695
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @SuperSandro2000 ,

I've tried installing _saltstack_ using `nix-env -i salt` and it fails with (^1):

```
...
Executing pipInstallPhase
/private/tmp/nix-build-salt-3002.2.drv-0/salt-3002.2/dist /private/tmp/nix-build-salt-3002.2.drv-0/salt-3002.2
Processing ./salt-3002.2-py3-none-any.whl
ERROR: Could not find a version that satisfies the requirement pyobjc-framework-businesschat==6.2.2 (from salt)
ERROR: No matching distribution found for pyobjc-framework-businesschat==6.2.2
builder for '/nix/store/w6p7cg9wj4wsinpsykm45v6j01bvw95x-salt-3002.2.drv' failed with exit code 1
error: build of '/nix/store/w6p7cg9wj4wsinpsykm45v6j01bvw95x-salt-3002.2.drv' failed
```

^1 It fails in a non-deterministic way, e.g. re-runs may produce failure referencing other pyobjc frameworks, e.g. `pyobjc-framework-colorsync`. I've also observed `contextlib2==0.6.0.post1` and more variants.

**Environment details:**

macOS 10.15.7
nix version 2.3.10
channel: `nixpkgs-unstable` (https://releases.nixos.org/nixpkgs/nixpkgs-21.03pre263062.980c4c3c2f6)

Full log attached: [nix-env-i-salt.log.txt](https://github.com/NixOS/nixpkgs/files/5816349/nix-env-i-salt.log.txt)
