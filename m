From: "tollb" <tollb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fossil: 2.15.1 -> 2.16
Date: Thu, 26 Aug 2021 02:43:18 +0000
Message-ID: <135710.c906042591@nixpkgs.nixlore.dev>
In-Reply-To: <135710@nixpkgs.nixlore.dev>
References: <135710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135710#issuecomment-906042591
X-GitHub-Login: tollb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Please note that I corrected an error in the URL in my previous comment.

I hope I'm not making this needlessly complicated, but it looks like there is some variability in how distributions are retrieving the fossil source. I thought it might be helpful to share a couple of other examples (hopefully I'm interpreting them correctly):

Gentoo's fossil package appears to match the URL in the fossil download page:

https://gitweb.gentoo.org/repo/gentoo.git/tree/dev-vcs/fossil/fossil-2.16-r1.ebuild

OpenSUSE appears to closely match the fossil download page (it looks like the name of the tar file is missing the "-src"):

https://build.opensuse.org/package/view_file/openSUSE:Factory/fossil/fossil.spec?expand=1

The potential downside with applying the approach used in Gentoo and openSUSE to nixpkgs is that it may make it more difficult to maintain the nix expression going forward. In both of the above examples, there is an additional value that must be updated and kept in sync with the package version (MY_TAG and fossil_uuid, respectively). Just bumping the version is not sufficient.

Ideally, there would be one URL per fossil release with a single filename and stable file hash used by all distributions. This would make it easier to insure that we had the same (hopefully correct) version as other distributions. I'm not sure the best way forward. Suggestions?
