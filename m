From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.CryptDES has unfree license?
Date: Wed, 24 Aug 2022 07:44:56 +0000
Message-ID: <188103.c1225324396@nixpkgs.nixlore.dev>
In-Reply-To: <188103@nixpkgs.nixlore.dev>
References: <188103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188103#issuecomment-1225324396
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder whether unfreeRedistributable was selected after the analysis

that was the best I could come up with, yeah.

I'm a bit conflicted about the license.
CentOS categorizes it as [BSD](https://centos.pkgs.org/7/centos-x86_64/perl-Crypt-DES-2.05-20.el7.x86_64.rpm.html) (no clause count) while I don't see anything on your Debian page but the [copyright file](https://metadata.ftp-master.debian.org/changelogs//main/libc/libcrypt-des-perl/libcrypt-des-perl_2.07-4_copyright) leads me to believe that they also think the license is "other".

We have the same issue with `Crypt::Blowfish`. Buildroot just [labels it as BSD-4](https://buildroot.uclibc.narkive.com/SXyOcIJt/patch-1-5-perl-crypt-blowfish-add-missing-license-declaration) and Fedora labels it as [BSD + other](https://lists.fedoraproject.org/pipermail/devel/2015-June/211278.html).

Last one I labeled unfree (let's do all of them) is `Crypt::IDEA`. EPEL labels it as [BSD with advertising](https://yum-info.contradodigital.com/view-package/epel/perl-Crypt-IDEA/).

Does anone have concrete ideas what license to give these packages? Do we maybe need yet another entry in licenses.nix?
