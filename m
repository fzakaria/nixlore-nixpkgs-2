From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thoughts on how to improve Linux kernel maintenance a bit
Date: Sat, 02 Oct 2021 14:20:18 +0000
Message-ID: <140281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140281
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Motivation

I'm one of the folks who are currently testing/merging/backporting Linux kernel updates. All in all, this is quite a smooth process thanks to @TredwellGit who tirelessly files update PRs in the first place and an existing updater-script.

However there are a few minor issues I have that I'd like to discuss here before submitting any code.

### Topics

#### Hardened Kernel

We have all active Kernel releases packaged and - if available - also [linux-hardened](https://github.com/anthraxx/linux-hardened) which provides a few additional security properties. However these releases lag behind the upstream Kernel usually, on a few occasions we had to wait for about a week[1][2].

However, Kernel updates are quite relevant usually, either because of important bugfixes or because of CVEs to be fixed. Because of that, we decided to ignore outdated hardened patches at some point[3] and right now the hardened kernel is broken rather regularly[4]. Another issue is what's supposed to happen if a kernel minor-release gets EOL and no hardened patches are available for the next higher minor release (that's also `_latest`)[5].

IMHO neither the "old" approach (awaiting hardened patches and thus delaying kernel updates for everyone) nor the current one (ignoring build failures) is optimal. Current ideas I have are:

* Drop all hardened kernels. With Nix it isn't very hard to re-add packages via an overlay.
* Use older versions of a Kernel for hardened variants (i.e. let's say we are at Linux `5.14.5` and want to upgrade to `5.14.6`, but no hardened patch is available yet. Now we upgrade to `5.14.6`, but use continue to use `5.14.5` for the hardened kernel).

#### Maintainer team

This is a rather trivial one :sweat_smile:

I noticed that I get pinged rather inconsistently on Kernel PRs which is totally understandable, I also wouldn't want to keep track of everyone I have to ping for each PR I open, especially because this is automatable.

Currently we seem to have a single person listed as maintainer for Kernels:

```
$ nix-instantiate -A linuxPackages.kernel.meta.maintainers --eval --strict
[ { email = "aseipp@pobox.com"; github = "thoughtpolice"; githubId = 3416; name = "Austin Seipp"; } ]
```

My suggestion is rather simple - we should for a maintainer team with both a team in the NixOS GH org and an entry in `maintainers/team-list.nix`. I'd nominate

* @NeQuissimus 
* @TredwellGit 
* @mweinelt 
* @alyssais 
* myself - if everyone's OK with that

and make sure the members are requested for a review on each Kernel bump.

--------------------

[1] https://github.com/NixOS/nixpkgs/pull/119543
[2] https://github.com/NixOS/nixpkgs/pull/125469
[3] https://github.com/NixOS/nixpkgs/pull/134692
[4] https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.linuxPackages_hardened.kernel.x86_64-linux/all
[5] https://github.com/NixOS/nixpkgs/pull/133587#pullrequestreview-728312140

---
GitHub: https://github.com/NixOS/nixpkgs/issues/140281
