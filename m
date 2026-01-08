From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: wazuh-agent
Date: Thu, 08 Jan 2026 00:58:01 +0000
Message-ID: <230623.c3721464209@nixpkgs.nixlore.dev>
In-Reply-To: <230623@nixpkgs.nixlore.dev>
References: <230623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230623#issuecomment-3721464209
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> DISCLAIMER: It's the first time that I'm contributing to Nix packages and sorry for newbie questions.

All good! We all start somewhere.

> I can even offer you a Proxmox NixOS VM with sufficient resources (32GB?) so you could test on the simplified flake without ruining your main machine's setup.

That could be useful - I'll have to get back to you on that later though

> I went through all the discussion in this issue and in [V3ntus#1](https://github.com/V3ntus/nixpkgs/issues/1). I reviewed the nixpkg PRs [@V3ntus](https://github.com/V3ntus) submitted ([#309573](https://github.com/NixOS/nixpkgs/pull/309573)) and looked at [@paulvictor](https://github.com/paulvictor) 's repo (https://github.com/paulvictor/wazuh.nix). I read through [@TheRealGramdalf](https://github.com/TheRealGramdalf) 's NixOS environment and Wazuh related nix files.
> 
> The point is that I'm pretty confused. I see no similarity between them. Even issues mentioned in https://github.com/TheRealGramdalf/nixos/tree/main/pkgs/wazuh aren't quite like the ones [@V3ntus](https://github.com/V3ntus) was dealing with.

The work I did is based on those you mentioned, the issues I listed in my docs are issues that were present previously, but did not show up for a couple different reasons - primarily extra hardening options that should ideally be employed (but weren't in previous works), differences in the approach taken (different tooling/methods of achieving the same result) and so on. I think it primarily boils down to the experience I have with specific areas of service hosting, security, and nixpkgs work as a whole - I was able to identify some issues that others may not have known to look for, just as others may identify issues I couldn't. 

Going off of memory I believe I started with the module work from @paulvictor (direct copy/paste) and adapted the code to use more modern/readable nix coding styles, and with the package following the same general process with tweaks to how the build process works based on my experience with [`dashy-ui`](https://search.nixos.org/packages?channel=unstable&show=dashy-ui&query=dashy-ui)

> E.g. [@V3ntus](https://github.com/V3ntus) and [@sjdwhiting](https://github.com/sjdwhiting) concluded that they are going to reverse engineer and implement Wazuh's `install.sh` in Nix and not use that script file directly; but in the documentation [@TheRealGramdalf](https://github.com/TheRealGramdalf) shared (https://github.com/TheRealGramdalf/nixos/blob/89b35f23bc173df56cbef49a45ce9c6d396a6d0b/pkgs/wazuh/README.md?plain=1#L180), I derive that he intends to use it.

This is one case of difference in approach. Nothing is concrete as of yet, so this may change in the future, but in general it's ideal to differ as little as possible from how the upstream packages are built. There are several reasons as to why, but one example is updates - if the `install.sh` script is changed in a future update, it's up to the maintainers to catch the change and update the nix equivalent. In the best case the package fails to build entirely, but it's entirely possible that it builds just fine, albeit with a lack of functionality or, in the worst case, a security flaw. Rewriting everything in Nix also adds development time should the script change, which could delay a release due to a trivial change in the update script if all the maintainers are unavailable - rather than letting the update script and CI infrastructure handle things.

> Another confusing thing is that [@paulvictor](https://github.com/paulvictor) seems to have managed to implement a working wazuh-agent flake but IDK how [@TheRealGramdalf](https://github.com/TheRealGramdalf) 's version is claimed to have numerous issues.

That is correct - the `wazuh-agent` in my work is _technically_ functional (perhaps with some minor tweaks/reverting certain WIP portions of the code), but it relies on "hacks" that aren't yet suitable for upstreaming into Nixpkgs, primarily surrounding `/var/ossec`.
Don't get me wrong - "hacks" like these have their place - it allows you to get a PoC or in some cases a serviceable product, but that's not _my_ goal - my goal is to write something people can rely upon (insofar as one can) to be secure.

> I think we got so close to a working setup several times in the last 2 years and even managed to submit PRs but somehow the last push wasn't done and IDK what was that last push :D I want to do that last push but I'm somehow overwhelmed by the amount of issues mentioned in https://github.com/TheRealGramdalf/nixos/tree/main/pkgs/wazuh while I expected everything to be almost taken care of.

This is partially due to my reluctance to start only with `wazuh-agent` - I have a WIP for the server components as well. Releasing a module for `wazuh-agent` now sets expectations and locks in a specific method of handling application files and data. Since both the agent and server share some of the configuration and data files, introducing one without considering the other would likely require manual migrations, or at worst, complete reinstallation. Developing them both at the same time without any guarantees allows for faster iteration on both at the cost of the immediate benefit of getting the agent upstreamed sooner.

> Can someone help me with this confusion? Again, sorry to bother you all but I really (eagerly :D) want this case to be resolved and am willing to find a way to contribute.

Again, no worries. It helps to have questions like this asked - we each have our own perspective on where things stand, and it can be hard for me to realize what has or hasn't been made clear unless people tell me what isn't.

~Gramdalf
