From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] systemd: apply patch for CVE-2020-13776
Date: Mon, 22 Jun 2020 09:12:00 +0000
Message-ID: <91048.c647390715@nixpkgs.nixlore.dev>
In-Reply-To: <91048@nixpkgs.nixlore.dev>
References: <91048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91048#issuecomment-647390715
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I digged into this patchset.

CVE-2020-13776 is fixed by `156a5fd297b61bce31630d7a52c15614bf784843`. See the https://github.com/systemd/systemd/pull/15991/files#diff-15f67a613ddd6933b407b80c01f2ae5eR53 test. In that regard, this PR should be good.

The systemd second PR I linked in my previous post is refactoring the various integer parsers. While it's not mitigating any CVE, it's mitigating some potential bugs with +-prefixed uids (which are not supposed to be valid as per the posix specification). `f5979b63cc305ba217dfd174b1bf0583bcf75a73` might be particularly interesting to backport. That being said, it'll depend on 5 commits coming from this patchset. Provided the original 6.7 score, I wouldn't bother to backport that. Note: I may be wrong, I'd like a second opinion on that.

> On the other hand, I'm wondering how other stable distros with older systemd versions handle this. Do they just always bump to the most recent major version, or do they maintain a patchset?

That's a good question, I have no idea, let's have a look. 

Debian, Fedora and Archlinux are targeting github/systemd/systemd-stable.

Debian:
- https://salsa.debian.org/systemd-team/systemd/-/blob/debian/master/debian/watch#L3

Arch:
- https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/systemd#n21 
- https://git.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD?h=packages/systemd#n94

Fedora:
- https://src.fedoraproject.org/rpms/systemd/blob/master/f/systemd.spec#_4
- https://src.fedoraproject.org/rpms/systemd/blob/master/f/systemd.spec#_32

This repo is supposed to contain the necessary backports for 245.x. 

This particular CVE hasn't been backported to systemd-stable though. Debian, Fedora and Arch are still subject to CVE-2020-13776.

That being said, `systemd-stable` is maintained by the systemd team, which can probably make some better decisions about what to backport than we can do. These backports are also painfree on our side since upstream is also in charge of cherry-picking the backports dependencies ;)

Overall, I think we should start following systemd-stable in place of systemd, at least for NixOS stable.

Let's merge this PR first though.
