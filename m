From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] k3s_1_23: remove; k3s_1_24: remove; k3s_1_25: remove
Date: Fri, 31 Mar 2023 14:26:53 +0000
Message-ID: <222604.c1492008851@nixpkgs.nixlore.dev>
In-Reply-To: <222604@nixpkgs.nixlore.dev>
References: <222604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222604#issuecomment-1492008851
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can always track all supported version on master until they run out of support

On stable branches we can only ever keep versions around that survive the end of the release.

All versions on all branches need to be maintained with updates (bugfixes, security issues, etc.) anyway.

I imagine the cycle like this:

---

We currently have 1.25 on NixOS 22.11. This means we need everything down to 1.26 in NixOS 23.05
for users to be able to upgrade.

Right now this means:
- We have NixOS 22.11 with just 1.25
- We are going to have NixOS 23.05 with 1.26, 1.27, 1.28, 1.29 to support updates
  - Everything except 1.29 will be EOL by the end of 23.05 :cry: 

Then we change the paradigm. Backport new k3s versions into the old release, and don't cut a new
NixOS release with versions we cannot support throughout the release lifetime. Communicate via
the release notes, that users need to upgrade to the latest version on the old release, before upgrading.

This means:
- Backport e.g., 1.30, 1.31, 1.32 into NixOS 23.05 so users can upgrade on the old release
- Mark unsupported versions with `meta.knownVulnerabiltiies` on the stable release, once they've reached their end of life
  - So that users notice they need to upgrade to a newer release
- Remove end of life versions on master regularly
- Launch NixOS 23.11 with just (for example) 1.33, since the previous NixOS release got backports up to 1.32
  - because 1.32 is not supported throughout the NixOS 23.11 release cycle

Releases past 1.29 are obviously fictional and I haven't looked into and don't know the release cycle or end of life dates right now.

The default version on a release probably needs to stay at the oldest one, so we don't accidentally force anyone into a migration they're not ready for. Even if that release is marked as `knownVulnerable`. The remark in `meta.knownVulnerable` should probably say to look for a newer k3s version in the release and do the migration asap.

Most importantly: Document this somewhere, where all present and future k3s maintainers can find, so the idea how to handle this doesn't get lost.
