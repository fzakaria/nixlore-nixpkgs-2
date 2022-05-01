From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LLVM needs additional maintainers (mainly for updates)
Date: Sun, 01 May 2022 01:52:23 +0000
Message-ID: <171047.c1114098443@nixpkgs.nixlore.dev>
In-Reply-To: <171047@nixpkgs.nixlore.dev>
References: <171047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171047#issuecomment-1114098443
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for starting this discussion.  I agree the importance of LLVM and packaging it /well/ and dutifully is not reflected in the attention we (collectively) are giving it.  As you say, this is critical, and also important to me.

> I'm basically only doing that work because Chromium requires bleeding-edge LLVM versions to compile (it's currently already difficult to compile Chromium with LLVM 14 even tough there isn't even a RC for LLVM 15 out - Google simply chooses to pick Git commits from the main branch...).

Sigh re:chromium being so intensely aggressive chasing latest LLVM.  Thank you for your efforts on this front!

> 1. Keeping `llvmPackages_git` up-to-date (this is mostly important to enable us to quickly package new LLVM versions as soon as the first RC is out without having to put in too much work at once). This requires most of the time. It currently requires resolving a lot of merge conflicts due to our GNU install dirs patches

The GNU install dirs patches are difficult, I agree.  The git stuff isn't so bad (although this last instance was rough) I think they're the biggest pain point re:getting things building (vetting/testing aside for now).  Hopefully the rest of what we need can be upstreamed soon, or is that not likely? Can we push on this? Or are there other options/approaches we can take? If that's not in the cards, how about we work on documenting what they do and why they're needed (or what to check to ensure things are as-expected) so that it's easier to port them with confidence?
They seem to have something to do with ensuring our outputs each have what they "should", but that isn't always clear when diffing outputs across versions-- as LLVM changes what it installs where or adds/removes files, or changes its build system code so a better understanding would be useful, IMHO.

> * LLVM recently switched to a bi-weekly release schedule (vs. just 1-2 additional releases per major version) so this will also require more time/effort. But we might not even want to package every bi-weekly release (especially since our staging workflow is probably to slow for that and it should cause quite a few rebuilds if `llvmPackages_latest` points to it).
> 
> * Updating `llvmPackages_latest` a super easy change (just one line) but testing is challenging (a full nixpkgs-review might be doable but one needs to exclude the transient dependencies from Mesa - using Hydra might be easier).
>   
>   * This work is already behind:

These can (and ideally they would--if we moved to latest as soon as was safe) be related issues-- if `llvmPackages_latest` is what's receiving the bi-weekly releases, I don't think any of us individual maintainers have the bandwidth/compute to keep up.  I don't, anyway.  A hydra job(set), maybe rigged to some update bot helper,  would be appropriate I think (although not my resources to allocate), especially for testing other platforms (+cross, (+musl, +static? :innocent:)).  Back when I helped update this more regularly, that's basically what I was doing on my own hydra instance + builders (which I no longer have).

I don't know if we can test for it, but Mesa has had (subtle) breakages from LLVM updates before (IIRC some AMGPU thing manifesting as a rendering issue for users?), not that we need more pressure on us about this :innocent: .  (Unfortunately I think we'll just need our unstable users to help us catch those things, I think)

> @dtzWill: What's your current status? IIRC I haven't seen your handles on LLVM PRs/issues often anymore but I could be wrong. Are you still interested in maintaining LLVM?

Apologies for not maintaining things more actively, I do use LLVM bits quite actively so I at least am good for kicking the tires.  See my recent PR's unbreaking LLVM 14 bits after the quick bump (speaking of which LLDB still needs fixing, I have some WIP bits on PR's for this...).  And FWIW a recent PR adding MLIR + flang (little rough).  I also maintain the 'lit' package although TBH that's quite simple to keep up-to-date :).

> Also: Maybe we want to make a “formal” llvm team.

If there's an LLVM team I'd like to be part of it.  I was away for a few years and I'm unfortunately incredibly busy for the next month or two, but this is important to me in what's likely a long-term way :).  I'll see what I can do, but I can't lead the charge.
