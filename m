From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Thu, 01 Dec 2022 10:47:36 +0000
Message-ID: <201859.c1333569828@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1333569828
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think NixOS has been much more forgiving than other distributions: people had almost 10 years to move away from python2, we're 2 years past the EOL date (already extended two times)

Which distros actually dropped Python 2 from its repositories? I see that Arch Linux did this recently (https://archlinux.org/news/removing-python2-from-the-repositories/), but Arch is generally way more edgy than us, and also they're working on it for a longer time.

Seeing other distros like Debian they still plan to keep Python 2 for a while, and focusing in dropping the libraries first that is what I am proposing here: https://wiki.debian.org/Python/FAQ#Python_2_support

> it's a security nightmare and burden to maintain for little benefits.

Again, I think mostly of the security and maintenance issues comes from the libraries that we ship with Python 2 (basically the whole set of supported Python libraries + a few overrides). Removing them and keeping just a few that are really important (like `configargparse` for `resholve`) shouldn't be a huge maintenance burden IMO.
