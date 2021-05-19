From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] clementine: fetchpatch to fix execution on wayland; some cleanup
Date: Wed, 19 May 2021 14:24:36 +0000
Message-ID: <121493.c844156038@nixpkgs.nixlore.dev>
In-Reply-To: <121493@nixpkgs.nixlore.dev>
References: <121493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121493#issuecomment-844156038
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I understand that it can be frustrating if a drive-by contribution drags on for too long and takes more effort than expected, but at the same time I do not want to compromise on review standards. Thank you for going the extra mile and looking for the source of the error.

I would prefer the `fetchpatch` solution for multiple reasons:

- it's upstream's choice when to cut a release. "Overriding" them on this can have negative consequences, like nix users filing upstream issues while not being aware that they are using an unstable version. See [this](https://news.ycombinator.com/item?id=19936320) related comment.
- 603 improvements are also 603 opportunities for new bugs. I don't know upstream's policy on changes to master and how "releasable" it is at any point in time. Again, I think its best to rely on them to decide which revisions end users should use.
- Shipping an unstable version is against the user's expectations. Users will likely assume that they are using the latest (or something close to the latest) stable version, which can be confusing e.g. when looking up help or documentation online.

I'm not opposed to shipping unstable versions in general, but if we do I would prefer if we are very explicit about this (i.e. adding an `-unstable` postfix to the package name or similar).

Would you consider staying on the old version and using `fetchpatch` instead? I'm not sure about the reformatting commit (there was some recent discussion about applying a formatter to nixpkgs, but I'm not sure what the current consensus is). Maybe it would be better to wait for a decision on treewide formatter, but I won't block this based on the formatting commit either way.
