From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambootracker: fix executable on Darwin
Date: Tue, 16 Mar 2021 14:52:28 +0000
Message-ID: <116338.c800327938@nixpkgs.nixlore.dev>
In-Reply-To: <116338@nixpkgs.nixlore.dev>
References: <116338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116338#issuecomment-800327938
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> /nix/store/3yx66xiiqkghq6w3xkc2410fh00z86zr-qttools-5.12.10-dev/bin/lrelease lang/bamboo_tracker_fr.ts -qm .qm/bamboo_tracker_fr.qm
> make[1]: *** [Makefile:410: .qm/bamboo_tracker_fr.qm] Segmentation fault: 11

Seems to be due to the sandbox being enabled in nixpkgs-review, can replicate this with `nix-build` + `sandbox = true` and nixpkgs-review 2.5.0. I can't imagine this PR causing it and I don't even know how I'd fix a SIGSEGV in `lrelease` either. Can you update your nixpkgs-review to a version that contains https://github.com/Mic92/nixpkgs-review/commit/aa9cc2f5e9199736af5167f8c3f406018b6a14e7 and try again?
