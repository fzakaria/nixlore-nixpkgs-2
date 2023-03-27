From: "apraga" <apraga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bio-bigfile: init 1.07
Date: Mon, 27 Mar 2023 15:46:20 +0000
Message-ID: <186462.c1485377325@nixpkgs.nixlore.dev>
In-Reply-To: <186462@nixpkgs.nixlore.dev>
References: <186462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186462#issuecomment-1485377325
X-GitHub-Login: apraga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rewritten the pull request to use nix version of kent. This package only works with version 335 as written in the official documentation of VEP (https://www.ensembl.org/info/docs/tools/vep/script/vep_download.html), a future package that I intend to submit to nix.

To use nix version of kent, we need to merge 2 PRs before this one 
   - #206991 to build kent latest version
   - #223411 to package header files with kent

To build kent 335, I had to patch utils. There are not needed by Bio-BigFile but it looked "cleaner" to patch that to somehow edit the buildPhase.
Any advice is gladly appreciated.
