From: "someplaceguy" <someplaceguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `/run/wrappers` not mounted when `boot.initrd.systemd.enable = true`
Date: Tue, 25 Jul 2023 18:09:47 +0000
Message-ID: <244737.c1650307962@nixpkgs.nixlore.dev>
In-Reply-To: <244737@nixpkgs.nixlore.dev>
References: <244737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244737#issuecomment-1650307962
X-GitHub-Login: someplaceguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @someplaceguy `IgnoreOnIsolate` defaults to true for mount units. They shouldn't be stopped by an `isolate` command.

Ah, that's interesting, I didn't know that. That said, I also noticed that systemd is stopping `initrd-fs.target` itself right after `initrd-cleanup.service` starts. And of course, `initrd-fs.target` is a direct dependency of `initrd-switch-root.target`, so systemd shouldn't have done that, I think (well, according to systemd's documentation, which unfortunately is quite vague).

To be honest I am starting to suspect that this is a bug in systemd itself, because I don't think any part of my configuration or patches should change the behavior of systemd or anything in the initrd (except perhaps for a couple of things I will mention at the bottom of this comment), since along with grub and the kernel, these are the very first things to run so they shouldn't be affected by anything that runs afterwards. And as far as I can tell, I haven't modified systemd or any systemd units that run inside the initrd (apart from the patches you provided and that I mentioned earlier). 

So I'm guessing, either there is a bug in systemd, or maybe there is some kind of dependency screw up (maybe some change done by NixOS?), but I find it unlikely given that there are so few units involved. Perhaps I will do an exhaustive manual check of all the dependencies just in case, when I have the time.

FYI, the `isolate` command has been a source of bugs in systemd and some of them are still unsolved. In fact, it seems to be worse because the systemd developers [have said relatively recently](https://github.com/systemd/systemd/issues/26364#issuecomment-1424242965) that the `isolate` command is known to be broken and they have recommended not to use it. Also, similar bugs have been reported when there are unusual dependencies or dependencies that directly or indirectly lead to cycles.

That said, I'd imagine that every Linux distro that uses systemd (almost all of them, basically) is using the same `isolate` command during boot, as well as identical units in this part of the boot process, because as far as I can see, that's how systemd is configured to boot by default. Since this is how almost every Linux distro boots nowadays, it's extremely surprising that nobody else is running into this issue, which is the same point you had made earlier. But still, for the reasons I mentioned above, it wouldn't be impossible for the bug to be in systemd.

Or at the very least, there is a very serious usability issue in systemd because even expert users and/or developers who (along with me, I suspect) have been using and administrating systemd-based systems and other Linux systems for years or decades cannot figure out why it's behaving so surprisingly. Furthermore, there doesn't seem to be an easy way to find out why it is behaving this way, i.e. which rules or events are directly triggering each subsequent event.

We can try to speculate what the problem is based on the order in which the events are happening, but this can only take us so far and it's very hard to be sure or to investigate what are the actual causes of such surprising behavior, and whether it's a bug in systemd or whether systemd is correctly following the specified unit rules (of which there are many, of many types, which interact in very complex ways, and some of which are unobservable because they are generated on-demand during boot).

> > plus I have about 200 patches applied to nixpkgs
> 
> Can you try with stock nixpkgs? If there's a bug in your 200 patches, obviously we can't help with that. What we need is a minimal way to reproduce this issue.

Well, that would surely be nice and I can try, but I assure you that would be a lot of work. Due to all the bug fixes and a few modifications and/or added features, my configuration doesn't evaluate properly in stock nixpkgs. Furthermore, even if it did, it wouldn't build correctly, because the majority of my patches are bug fixes for build failures that I've experienced in my particular build environment.

That means I would literally have to go through almost all the patches one-by-one to see if I could eliminate them, along with any configuration that depends on it (if necessary).

I think it would be much easier to start by manually bisecting my NixOS configuration, in the sense of trying to remove half of the config, see if the issue remains, and keep repeating that until I figure out which parts of the configuration trigger the issue. Only then it would make sense to start removing patches, because then very few of them would be necessary anymore. But that would still be a lot of work, because my NixOS config is extensive and complex, spread out over multiple interdependent files and I can't really change my system directly, I would first have to set up my config to boot in a VM, which will also not be trivial despite the built-in NixOS support for that.

Furthermore, if the underlying bug turns out to be nondeterministic (e.g. due to some kind of race condition) and it only manifests itself under some set of circumstances, it could make it much harder to pinpoint exactly where the problem is, if the minimal config doesn't trigger it frequently.

The comment and subsequent edit provided by @misuzu adds convincing evidence that this is indeed a nondeterministic issue which may be hard or impossible to reproduce in a minimal config. If that is the case, it will be much easier to debug the issue in my current full config, which can reproduce it 100% of the time.

But still, I will try doing that when I have the opportunity and see how far I can get.

Finally, let me just mention a few things that come to mind regarding what could be affecting systemd or initrd in my particular configuration. As far as I can remember right now, the only non-standard parts of my config that could affect them are: 1) my use of a ZFS pool for my root fs (and another one for my `/boot` fs), 2) my custom Linux kernel config, which apart from the standard NixOS options contains additional recommended hardening options, and a few others as well, 3) the use of gcc's `-march=znver1` as a build option for my entire system, and 4) using NixOS itself (which is quite different from other distros).

All of these have been the source of problems/bugs in the past, some of them quite unusual and/or tricky, but nothing substantial that couldn't be figured out eventually.

I also have one kernel patch but it's entirely unrelated, I believe, as it's just a workaround for a hardware bug (USB SATA adapter) that a kernel maintainer provided to me but didn't want to integrate upstream.

I think everything else is probably being used by at least hundreds of thousands or even millions of other systems, even combined together, I would guess (such as using UEFI + grub + LUKS, for example).

Sorry for my extremely verbose comment(s)!
