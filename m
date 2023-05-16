From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tcl, tk: 8.6.11 -> 8.6.13
Date: Tue, 16 May 2023 17:14:25 +0000
Message-ID: <223377.c1550064391@nixpkgs.nixlore.dev>
In-Reply-To: <223377@nixpkgs.nixlore.dev>
References: <223377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223377#issuecomment-1550064391
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for what it's worth, I don't _think_ that #232089 and #232148 are related. The dtdocbook/instant program in CDE seems to build and link properly, and it only really seems to fail due to some specific locale issue. It's perfectly able to link to Tcl 8.6 and the only reason I wind up overriding `TCLLIB` in #232148 is so I can get CDE to link to 8.5 instead to work around the issue. It's necessary because CDE hardcodes `-ltcl8.6` (but does still support 8.5 in version 2.3.2 as far as I can tell, having looked through the mailing list.)

There may be some overarching problem with this update that lead to #232148, but my personal suspicion is that it's actually a dependency update in Tcl that broke some old deprecated locales (maybe ones that are not ISO/IEC 2022 compliant, or perhaps otherwise just too archaic to keep supporting.) But, that's just my hunch, and I haven't had time to properly root-cause it yet.

Just wanted to make this note here to hopefully prevent any unnecessary confusion.
