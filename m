From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using the `llmvPkgs_15.stdenv` toolchain
Date: Sat, 28 Jan 2023 16:59:03 +0000
Message-ID: <213144.c1407440106@nixpkgs.nixlore.dev>
In-Reply-To: <213144@nixpkgs.nixlore.dev>
References: <213144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213144#issuecomment-1407440106
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, clangStdenv still uses libstdc++ on linux as otherwise things built with clangStdenv (eg chromium) could not link to libraries built with stdenv (nearly everything). pkgsLLVM is a package set containing packages built with libc++ from stdenv up, and possibly with lld, but I'm not sure. Maybe try `pkgsLLVM.stdenv.mkDerivation`.
