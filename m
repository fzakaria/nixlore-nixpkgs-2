From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imagemagick: 7.1.0-57 -> 7.1.0-60
Date: Fri, 03 Feb 2023 23:49:28 +0000
Message-ID: <212205.c1416537146@nixpkgs.nixlore.dev>
In-Reply-To: <212205@nixpkgs.nixlore.dev>
References: <212205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212205#issuecomment-1416537146
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out this was fixed upstream in https://github.com/ImageMagick/ImageMagick/commit/6192ed29eb8db563a09093b0529933f2b09645f2. I think we should build `perPackages.ImageMagick` from the same source as `imagemagick`, e.g. using the configure flag `--with-perl`. I've pushed a commit but it fails with
```
ERROR: Can't create '/nix/store/4r62651pfraj819rpyvmbq8pg2bq6k71-perl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi/Image'
mkdir /nix/store/4r62651pfraj819rpyvmbq8pg2bq6k71-perl-5.36.0/lib/perl5/site_perl/5.36.0/x86_64-linux-thread-multi/Image: Permission denied at /nix/store/4r62651pfraj819rpyvmbq8pg2bq6k71-perl-5.36.0/lib/perl5/5.36.0/ExtUtils/Install.pm line 470.
```
Can someone help me?
