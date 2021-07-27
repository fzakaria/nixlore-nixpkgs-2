From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: 14.0.5 -> 14.1.0
Date: Tue, 27 Jul 2021 15:44:09 +0000
Message-ID: <131017.c887622827@nixpkgs.nixlore.dev>
In-Reply-To: <131017@nixpkgs.nixlore.dev>
References: <131017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131017#issuecomment-887622827
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And if 6-month old software is "stale", then frankly 90% of the internet is running on extremely stale software

For most software it probably isn't - many packages only receive one or two updates per year, but GitLab is updated constantly.

> A continual trickle of updates means every time you think you're just updating to make sure you're security patched, oops, it could break everything - hope you were planning on staying late tonight...

This point really is secondary - the main point is that failing to backport will leave a vulnerable and obsolete version of GitLab that no one should be running in stable. The mindset of not backing up your production servers because you're running off of stable won't work in general, but especially not with GitLab.

GitLab issue bug fixes only for their latest stable release and security patches for the two previous monthly releases, leaving three months of unapplied security patches in the best case, if we don't backport. See the [release and maintenance policy](https://docs.gitlab.com/ee/policy/maintenance.html) for more info.

> Incidentally if it's not safe to skip versions in upgrades for GitLab, then that itself is something I would worry about a _lot_, as it implies that a user's system that gets neglected for a few months (perhaps an auto-update trigger got broken?) would be in for trouble the next time they do update.

The upgrade guidelines state that, when upgrading from one major version to the next, you have to go from the last minor of the previous major release to the first minor release of the next major release. Jumping between minor and patch releases within the same major release should be fine.

> GitLab is a package that exposes APIs left, right and centre. People build all sorts of integrations with GitLab that may be sensitive to all kinds of subtleties and corner cases.

True, but even outside NixOS, there's no way to run an instance of the same minor version of GitLab with security patches for six months, because such a release doesn't exist. If you're that sensitive to potential API changes and don't want to update your code, your only alternative is to not upgrade at all. The way you would normally would run GitLab on any other distro is to add their third-party repository, install and update it from there, always getting the latest stable release, so this is nothing unique to NixOS. If you've been running GitLab somewhere else, you should be used to this, especially if you're at the level where you're heavily utilizing the API.

Also, major revisions and deprecations to the APIs are only made in major releases. Depending on the timing, we may have to backport major releases to be able to stay up-to-date (they _should_ release on May 22 every year, which sadly collides with our release schedule). That's not really relevant to this PR, though, since this is a minor release update.
