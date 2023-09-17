From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: feature request: fetchZip: repack option to recompress the output
Date: Sun, 17 Sep 2023 22:39:27 +0000
Message-ID: <255657.c1722585875@nixpkgs.nixlore.dev>
In-Reply-To: <255657@nixpkgs.nixlore.dev>
References: <255657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255657#issuecomment-1722585875
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i'm playing with `fetchZip`'s `postFetch`, note that the hashing of the content has to happen before the repacking -_-
(unless the repacking is deterministic, which i would think isn't a guarantee
and would still mean i have to recreate the repacking stage in the prefetching of the url in assembling versions.nix...)

~~it seems to me the build directory's size is the limit triggering the hydra failure~~
~~(going by the failing stage being unpacking and not installing)~~

~~i guess that eliminates the options of just outputting the original tarball after checking its content~~
~~or even applying the compression that the cache probably does at some point, before the check~~

edit: ignore that, this is only the fetching derivation, installing is a separate derivation
