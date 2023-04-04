From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gptfdisk: Backport upstream fix for popt 1.19
Date: Tue, 04 Apr 2023 10:51:16 +0000
Message-ID: <221066.c1495756724@nixpkgs.nixlore.dev>
In-Reply-To: <221066@nixpkgs.nixlore.dev>
References: <221066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221066#issuecomment-1495756724
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could `fetchpatch` from Debian's patch: <https://salsa.debian.org/debian/gdisk/-/raw/0170456c4f021a6d98df7decf4e23d573109ff34/debian/patches/handle-plugged-memory-leak-from-popt>

There's at least a lot of prior art for doing that in nixpkgs to avoid vendoring a patch and their patch looks better than the [leaky Fedora patch](https://src.fedoraproject.org/rpms/gdisk/raw/71100f6fd84dd21f1346917e4fa84a2eccdb70c3/f/gdisk-1.0.9-poptmisuse.patch) or the [split](https://raw.githubusercontent.com/archlinux/svntogit-packages/18087e06ebd310cfb5b3891ede192c83d07bbb94/trunk/popt-1.19.patch) [patch](https://raw.githubusercontent.com/archlinux/svntogit-packages/18087e06ebd310cfb5b3891ede192c83d07bbb94/trunk/popt-1.19-follow-up.patch) in Arch ([Gentoo patch](https://gitweb.gentoo.org/repo/gentoo.git/plain/sys-apps/gptfdisk/files/gptfdisk-1.0.9-popt_segv.patch?id=2dc57d72ada009425ab74d4ff46064a17d477782) is the same as Debian's)
