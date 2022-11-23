From: "phfroidmont" <phfroidmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patroni NixOS tests time out
Date: Wed, 23 Nov 2022 14:58:40 +0000
Message-ID: <202459.c1325210015@nixpkgs.nixlore.dev>
In-Reply-To: <202459@nixpkgs.nixlore.dev>
References: <202459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202459#issuecomment-1325210015
X-GitHub-Login: phfroidmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the problem locally, even using the exact commit from one of your examples works:
```
nix build github:nixos/nixpkgs/c9538a9b7074925ac117835c775fb81d0e7f98fa#nixosTests.patroni
```

Now by looking at hydra logs, my understanding is that the test waits for the patroni service to be started to consider the VM booted.
To address the timeout issue, I think configuring the patroni service to fail after x attempts should do the trick.
I would like to be sure and also fix the actual root cause but I don't know how without being able to reproduce.

~~Any idea on how I can investigate this further?~~

EDIT:
I didn't realize the failing test was for `aarch64-linux`.
Adding `--system aarch64-linux` runs the test (I have `boot.binfmt.emulatedSystems = [ "aarch64-linux" ];` in my config) but it is terribly slow, 1h at this point and VMs haven't finished booting.
