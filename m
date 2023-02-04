From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imagemagick: 7.1.0-57 -> 7.1.0-60
Date: Sat, 04 Feb 2023 12:23:02 +0000
Message-ID: <212205.c1416738472@nixpkgs.nixlore.dev>
In-Reply-To: <212205@nixpkgs.nixlore.dev>
References: <212205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212205#issuecomment-1416738472
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda good catch! For now, I recommend you simply add something like
```nix
patches = [ fetchPatch {
  name = "update-tga-test-hash.patch";
  url = "https://github.com/ImageMagick/ImageMagick/commit/6192ed29eb8db563a09093b0529933f2b09645f2.patch";
}];
```
to `perl-packages.nix`, best if accompanied by a comment and/or a link to a bug report, or this PR, so that we have a working build.

Creating the Perl package out of ImageMagick itself sounds like a tricky change. But maybe not, of course, so if you can make that fit the way `perlPackages` work (and e.g. produce variants for all perl versions), you can submit a different PR. I would check with @stigtsp, who I gather is in charge of `perl-packages.nix`.
