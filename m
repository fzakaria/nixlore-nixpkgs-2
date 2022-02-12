From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spdx-license-list-data: 3.15 -> 3.16
Date: Sat, 12 Feb 2022 15:14:50 +0000
Message-ID: <159182.c1037253457@nixpkgs.nixlore.dev>
In-Reply-To: <159182@nixpkgs.nixlore.dev>
References: <159182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159182#issuecomment-1037253457
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's unrelated to the version bump but shouldn't this also install `exceptions.json`? After all it's part of the SPDX definitions.

Honestly, I simply don't know. I guess it's for historical reasons, as it was always™ this way (c5d06b022b22d0e542ce2ffd0fe092317758fb03).

This package also exists in [other repositories](https://repology.org/project/spdx-license-list-data/versions) with other contents.
For example, [Alpine](https://git.alpinelinux.org/aports/tree/community/spdx-licenses/APKBUILD) creates a package for each file format. [Void Linux](https://github.com/void-linux/void-packages/blob/master/srcpkgs/spdx-licenses-list/template) creates packages for _some_ file formats. [Debian](https://github.com/Debian/spdx-licenses), however, only ships the txt file versions.

Thus, I pushed another commit to this PR to include _all_ formats without breaking compatibility. @c0bw3b, would you please take another look?
