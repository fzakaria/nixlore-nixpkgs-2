From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpython: have powerpc64le use "ppc64le" to follow PEP600
Date: Sun, 10 Apr 2022 03:18:11 +0000
Message-ID: <168083.c1094166560@nixpkgs.nixlore.dev>
In-Reply-To: <168083@nixpkgs.nixlore.dev>
References: <168083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168083#issuecomment-1094166560
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem that leads to that error building PyQt5 and stops you from using qutebrowser is that sip generates a wheel name for PyQt5 that pip does not believe is correct. The ultimate problem on PowerPC seems to be that in some situations the architecture is called `ppc64le` and on others it's called `powerpc64le`.

> That's why I checked the behavior on Debian, which is definitely the distribution with the best support for ppc64le. **Debian puts ppc64le in the wheel name.**

What do NixOS and Debian (and Fedora, if you can test it easily) print for `python3 -c 'import sysconfig; print(sysconfig.get_config_var("EXT_SUFFIX"), sysconfig.get_platform())'`? That's what Python itself believes its architecture to be, not what pip labels the wheels it will accept. The issue is that those two things are different on NixOS.

> They'll probably look at me strangely and ask what this weird "nix" stuff is all about and tell me to just run `./configure` without any options or environment variables, like everybody else does.

I understand the sentiment, but I'm pretty sure this will give you a Python which calls the architecture `powerpc64le` (and will say such when running the command above). The [manylinux bug report](https://github.com/pypa/manylinux/issues/687#issuecomment-665645798) agrees that `ppc64le` is nonstandard and not intended by the Python developers.

It turns out further in that thread that CentOS/RHEL/Fedora patches their Python to call the architecture `ppc64le` for whatever reason, that this made it into the manylinux wheel names (which are based on the CentOS "ABI") by accident in PEP 600 and its predecessors, and that they regret this mistake and wish to change it back to `powerpc64le` in the future (at least that's how I interpret it). I don't think that change has happened yet, but if it's not too much headache it might be good to test that command I gave you on the Fedora versions mentioned in that comment.

That issue is also where I would post a comment to ask for upstream's opinion, and what the planned future names are for both the architecture as returned by `sysconfig.get_platform()` and as defined in the wheel name, and if the PEP will be updated accordingly. Your patch proposes to change the architecture Python reports itself as to `ppc64le` on NixOS, which disagrees with the Python developers' intent and I think is moving in the wrong direction, although I admit it will cause it to match the wheel name and fix the issue.

> Unfortunately PyQt5 has needed a manylinux wheel since February: #163589

The reason this issue originally occurred on aarch64 is that sip was updated past 5.2.0, which started to build manylinux wheels by default, with an invalid name. However, sip has an option to turn this off. Manylinux wheels are pretty useless with NixOS because a) they refer to libraries by paths only present on a NixOS system, instead of generic paths that would be on many distros, and b) you can't actually do anything with them anyway, they only exist for a few seconds between the package build completing and the wheel being installed in the next phase.

Therefore, I propose that the ultimate solution is to patch sip to not build manylinux wheels by default (or perhaps to forbid building them entirely), and instead build a wheel for the specific system on which it will be installed like it did before, thus sidestepping this problem of the architecture name entirely. It's not clear to me if this works properly under cross-compilation, or if cross-compilation even works properly now (I suspect not).

I can look into creating this patch myself (and will be sure to test it on aarch64 if you create it), but it should be easy for you to check if simply patching `self.manylinux` to `False` [here](https://riverbankcomputing.com/hg/sip/file/tip/sipbuild/project.py#l342) fixes the build. I didn't originally patch sip this way because a) the way it names manylinux wheels was clearly broken and b) I hadn't thought this far through the implications of using manylinux wheels on NixOS. But if they are causing us this much headache and won't be useful in the future, maybe it's good to just avoid them.
