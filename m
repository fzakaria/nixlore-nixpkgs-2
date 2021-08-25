From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] perlPackages: init 3 perl packages
Date: Wed, 25 Aug 2021 12:34:13 +0000
Message-ID: <135667.c905461745@nixpkgs.nixlore.dev>
In-Reply-To: <135667@nixpkgs.nixlore.dev>
References: <135667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135667#issuecomment-905461745
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The BarcodeZBar module is sourced through the zbar pkg in nixpkgs but when building errors with:

`Warning (mostly harmless): No library found for -lzbar`

Contrary to this log it isnt harmless at all.

Not sure why `propagatedBuildInputs` and  `NIX_LDFLAGS` are not working here but modifying the makefile.PL to include zbar.lib directly works

Processor.t requires network access
