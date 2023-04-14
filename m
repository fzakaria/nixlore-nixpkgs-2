From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: append $ORIGIN to Runpaths
Date: Fri, 14 Apr 2023 01:16:45 +0000
Message-ID: <226038.c1507796665@nixpkgs.nixlore.dev>
In-Reply-To: <226038@nixpkgs.nixlore.dev>
References: <226038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226038#issuecomment-1507796665
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @layus, and thank you! I start at the end and work back to the beginning

> `--add-needed` ...
> ... I find their solution very elegant. It makes the implicit dlopen dependency explicit

Yes, and this is also what I started with when we have encountered `libnvrtc.so` failing to load its builtings (`libnvrtc-builtins.so`): https://github.com/SomeoneSerge/nixpkgs/commit/f55d2a112dc33855bad42980bf93d684505cbe6d.
This works, however as you just noted, this is not the first time we encounter this issue: `libcudnn_cnn_infer.so` has troubled as first and long time ago, and for all this long time we didn't even notice that our `libnvrtc.so` [didn't](https://github.com/NixOS/nixpkgs/pull/224848#issuecomment-1499921055) always work. Looking at `cuda_nvrtc.src`, all the libraries there come with an empty runpath and empty DT_NEEDED. In other words, they're all suspect to randomly calling `dlopen()` with any of their neighbours as targets. Ultimately, I think in this situation we should save developers' time and let cuda libraries "see" adjacent files when they dlopen, without waiting for the next report

With this assumption, we should either put $n^2$ entries in each DT_NEEDED (taking care to skip certain libraries, the so called "stubs"), or we append an equivalent of `$ORIGIN` to the runpaths. The remaining question is `$ORIGIN` vs the store path. I tried to inquire on matrix, but ended up arbitrarily picking `$ORIGIN`, because it meant that larger part of the outputs' content is constant. I'm aware this means that copying these binaries to other locations affects the linker's search order. I'm not particularly opposed to replacing it with `${placeholder "out"}/lib`, or with making autopatchelf compute an actual equivalent of `$ORIGIN` (thinking of libraries that live elsewhere than `$out/lib`)

> What I worry about here is feature creep

Yes, this was my exact concern and the reason I wanted to wait for someone contributing to `autoPatchelf`.
As a matter of fact, I have caught myself wishing for an unconditional `--append-rpath` and `--prepend-rpath` more than, but you're right that usually there's a better way without them. In https://github.com/NixOS/nixpkgs/issues/225240 however I specifically want to ignore `DT_NEEDED` and append a path unconditionally. I'm still not sure if I'd rather solve this by introducing `--append-rpath` or `--append-parent-dir`

> Won't we soon need another flag to prepend paths

Tbh, I feel like providing both

> Why do you append these paths instead of prepending

This is a good question. I can provide only a few tangential arguments in favour of keeping the append way:

- I'm trying to address a particular failure mode where cuda libraries try to locate their builtins and do not find anything at all. Lowest priority/`--append-rpath` is sufficient
- I feel like dependencies explicitly defined in `DT_NEEDED` (if any) should have a higher priority

> Do you need $ORIGIN added everywhere

Current intent is to patchelf all shared libraries

> Do you really need an indirect, relative path like `$ORIGIN`

As admitted above, I don't really need it. I tried to find if there is a preferred way in nixpkgs and it seemed like there really isn't.

To speculate a little more on this, it seems to me that `$ORIGIN` is only dangerous when one copies the binaries. I didn't test this, but it seems like the dynamic linker should resolve symlinks before evaluating `$ORIGIN`. In other respects, `$ORIGIN` even has nice properties: e.g. fewer unique files in the store when using several nixpkgs revisions.


> Do you really need $ORIGIN added to the libraries ? If you only need the binaries

I specifically want to address the libraries. This PR modifies the executables as well, but it's more of a side effect that I don't mind. We probably should do this to the executables as well, but they're a more complicated story we didn't really touch upon

---

This turned to be a pretty long reply, but I think it fills in most of the missing context. As you see there are indeed alternatives available. What do you think?
