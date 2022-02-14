From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Current GNOME ISO exceeds Hydra output limit on Hydra
Date: Mon, 14 Feb 2022 22:32:13 +0000
Message-ID: <159612.c1039639268@nixpkgs.nixlore.dev>
In-Reply-To: <159612@nixpkgs.nixlore.dev>
References: <159612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159612#issuecomment-1039639268
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some selected large packages that jump out at me:

* linux-firmware-20211216 is 791 MB; might it make sense to try to split that up somehow and drop less important firmware from the ISO?
* speech-dispatcher-0.11.1 pulls in multiple speech systems, including mbrola-3.3 at 677 MB and flite-2.2 at 64 MB; do we need them all?
* There are two copies of webkitgtk-2.34.5 with different hashes, at 124 MB each; one of them is used only by yelp-41.2.
  * #160278
* icu4c-67.1 and icu4c-70.1 are both 36 MB; the former is used only by spidermonkey-78.15.0
* There are two copies of grub-2.06 with different hashes, at 32 MB each, both pulled in directly by system-path.
* There are two copies of openblas-0.3.19 with different hashes, at 29 MB each, one pulled in by opencv-4.5.4, and the other by blas-3 and lapack-3.
* systemd-minimal-249.7 is 12 MB and should be redundant with systemd-249.7.
  * Yeah, I know this is there to solve an annoying circular build dependency issue—I was responsible for the [hack](https://github.com/NixOS/nixpkgs/pull/97008) that led to the [current solution](https://github.com/NixOS/nixpkgs/pull/98998).
