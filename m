From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compiling nixos -> darwin gives infinite recursion error
Date: Wed, 14 Apr 2021 13:19:10 +0000
Message-ID: <107241.c819512028@nixpkgs.nixlore.dev>
In-Reply-To: <107241@nixpkgs.nixlore.dev>
References: <107241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107241#issuecomment-819512028
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that buildPackages.llvmPackages.stdenv.cc *does* compile, which seems to also just be clang. I put that in instead of buildPackages.llvmPackages.clang, and it fixed the infinite recursion but started breaking all of the compilation (command line options not recognized, for instance), which leads me to believe it's the wrong version of clang, probably from earlier in the bootstrapping process.
