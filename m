From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Wed, 17 Nov 2021 21:07:53 +0000
Message-ID: <129503.c972028582@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-972028582
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't call the PGO data unfree or a blob, just binary. While it is a binary format, so is PNG and we already have a whole lot of packages that have them in them.

The PGO format is llvm-specific and not something that is Mozilla-proprietary. Downloading the [PGO data](https://firefox-ci-tc.services.mozilla.com/api/index/v1/task/gecko.v2.mozilla-release.revision.9fcea995d1dabc5a4f4ef3811dc0e6e00d88cbe3.firefox.linux64-profile/artifacts/public/build/profdata.tar.xz) gives us a tar with profdata file in it.
`llvm-profdata show -all-functions merged.profdata` (with llvm13, may also work with an older version) gives us the data that is stored in the file - it's not arbitrary bytecode that we are used from other blobs like firmware blobs.

Generating the data ourselves would **really** push r13y of the nix sandbox to the limits. While the current Firefox is not reproducible afaik, this would most certainly make it an absolute nightmare.
Mozilla's PGO data will probably give us more useful data than just "we started the browser and quit it". Even if they just give us that and no "real" browsing where somewhat user activity is sampled, we still get a fully reproducible and downloadable file that we can incorperate into our build without going through the valley of pain that is spawning an entire graphical environment and generating the file.
