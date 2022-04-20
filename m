From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] singularity: fix defaultPath and reflect upstream changes
Date: Wed, 20 Apr 2022 19:38:56 +0000
Message-ID: <158486.c1104385813@nixpkgs.nixlore.dev>
In-Reply-To: <158486@nixpkgs.nixlore.dev>
References: <158486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158486#issuecomment-1104385813
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is either a by-design restriction posted by the upstream or caused by the NixOS module bug you found in previous review

I think it's a restriction of `nvidia-docker-cli`, but I'm not sure.
But the implication is that there are combinations of `without-suid` and `use nvidia-docker-cli` that are not allowed, so the nixos module maybe should test for them and warn users.

> How about testing with plain-built singularity package? (without using the executable from the NixOS module)

I.e. the executable that relies on user namespaces? I haven't tried that yet, but I should.

> Sorry, but I'm familiar with neither nvidia nor ldconfig. Could you tell me more about them?


Yeah, I'm just figuring out myself 😆 
Long version: _The story is that singularity doesn't have good means of discovering nvidia userspace drivers (e.g. `libcuda.so`) which on NixOS live in the impure `/run/opengl-driver/lib`. These are necessary to use something like docker://nvcr.io/nvidia/pytorch:22.03-py3. What singularity does is it either greps the output of `ldconfig -p` (a bunch of lines of the form `$soname (...) => $path`) or the output of `nvidia-container-cli list`. The former, ldconfig, fails because on NixOS there's no (need for) cache for the dynamic linker. The latter would print absolute paths to libraries in `nvidia_x11`, were it not for the suid issue. I think neither is what we want: on NixOS we want to use paths in `/run/opengl-driver/lib`, and on non-NixOS we want to use system's `ldconfig -p`, which would output system's drivers, rather the ones in the nix store_

Short:
- I worked out a hack that works on my system, it just substitutes `ldconfig` with a shell script that scans `/run/opengl-driver/lib` to make a temporary cache: https://gist.github.com/SomeoneSerge/cf1210bf2a3eb2d7ad8adb4dac1816e3. I tested this on the old version of your PR, I'll reiterate soon
  - Again, to be clear: this is all to make `singularity run --nv --bind /run,/nix docker://nvcr.io/nvidia/pytorch:22.03-py3 -- python` work
- I'm pretty sure `"${glibc}/bin/ldconfig` is never what we want (neither on NixOS nor non-NixOS)
